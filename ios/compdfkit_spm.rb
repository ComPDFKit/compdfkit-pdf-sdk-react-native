# frozen_string_literal: true

# Resolves ComPDFKit & ComPDFKit_Tools iOS frameworks through Swift Package
# Manager (single product "ComPDFKit") and automatically embeds the resulting
# dynamic frameworks into the host app bundle via CocoaPods' generated
# `Pods-*-frameworks.sh` script (without modifying the host `project.pbxproj`).

module ComPDFKitSPM
  PACKAGE_URL = "https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package.git"
  PRODUCT_NAME = "ComPDFKit"
  EMBED_FRAMEWORKS = ["ComPDFKit.framework", "ComPDFKit_Tools.framework"].freeze
  LEGACY_POD_NAMES = ["ComPDFKit", "ComPDFKit_Tools"].freeze
  MINIMUM_COCOAPODS_VERSION = "1.10.0"

  EMBED_MARKER_BEGIN = "# [ComPDFKit SPM Embed] Begin"
  EMBED_MARKER_END = "# [ComPDFKit SPM Embed] End"

  EMBED_SCRIPT_BLOCK = <<~'SCRIPT'
    # [ComPDFKit SPM Embed] Begin
    for COMPDFKIT_FW in "ComPDFKit.framework" "ComPDFKit_Tools.framework"; do
      COMPDFKIT_SRC=""
      for COMPDFKIT_DIR in "${BUILT_PRODUCTS_DIR}" "${BUILT_PRODUCTS_DIR}/PackageFrameworks" "${OBJROOT}/UninstalledProducts/${PLATFORM_NAME}"; do
        if [ -d "${COMPDFKIT_DIR}/${COMPDFKIT_FW}" ]; then
          COMPDFKIT_SRC="${COMPDFKIT_DIR}/${COMPDFKIT_FW}"
          break
        fi
      done
      if [ -n "${COMPDFKIT_SRC}" ]; then
        install_framework "${COMPDFKIT_SRC}"
      fi
    done
    # [ComPDFKit SPM Embed] End
  SCRIPT

  class << self
    def active?
      @active == true
    end

    def activate!(default_version)
      verify_cocoapods_version!
      @active = true
      @default_version = default_version
    end

    def package_url
      local_path = env_value("COMPDFKIT_IOS_SPM_PATH")
      return File.expand_path(local_path) if local_path

      env_value("COMPDFKIT_IOS_SPM_URL") || PACKAGE_URL
    end

    def requirement
      # Local Swift package references ignore requirement in RN's spm.rb,
      # but passing a hash keeps the call signature uniform.
      branch = env_value("COMPDFKIT_IOS_SPM_BRANCH")
      return { kind: "branch", branch: branch } if branch

      version = resolved_version
      { kind: "exactVersion", version: version }
    end

    def resolved_version
      env_ver = env_value("COMPDFKIT_IOS_SPM_VERSION")
      return env_ver if env_ver

      if defined?($ComPDFKitIOSVersion) && !$ComPDFKitIOSVersion.to_s.strip.empty?
        return $ComPDFKitIOSVersion.to_s.strip
      end

      @default_version
    end

    def verify_cocoapods_version!
      return unless defined?(Pod::VERSION) && Gem::Version.correct?(Pod::VERSION)
      return if Gem::Version.new(Pod::VERSION) >= Gem::Version.new(MINIMUM_COCOAPODS_VERSION)

      raise Pod::PlainInformative,
            "[ComPDFKit] SwiftPM integration requires CocoaPods #{MINIMUM_COCOAPODS_VERSION} or newer " \
            "(found #{Pod::VERSION}). Please update CocoaPods"
    end

    def verify_no_legacy_pods!(installer)
      return unless active?

      podfile_deps = installer.podfile.dependencies.map(&:root_name)
      found = LEGACY_POD_NAMES & podfile_deps
      return if found.empty?

      raise Pod::Informative, <<~MESSAGE
        [ComPDFKit] Detected legacy CocoaPods dependencies in your Podfile: #{found.join(', ')}.
        @compdfkit_pdf_sdk/react_native now resolves ComPDFKit and ComPDFKit_Tools via Swift Package Manager.
        Keeping those Podfile entries causes duplicate framework / "Multiple commands produce" errors.
        Please remove `pod 'ComPDFKit'` and `pod 'ComPDFKit_Tools'` from ios/Podfile and run `pod install` again.
      MESSAGE
    end

    def configure_shared_build_dir!(installer)
      return unless active?

      target = installer.pods_project.targets.find { |t| t.name == "react-native-compdfkit-pdf" }
      return unless target

      # Place react-native-compdfkit-pdf in the shared Pods build directory so Xcode
      # collects ComPDFKit.xcframework-ios.signature once instead of twice during archive
      # (which otherwise fails with "File exists" when copying into .xcarchive/Signatures).
      target.build_configurations.each do |config|
        config.build_settings["CONFIGURATION_BUILD_DIR"] = "${PODS_CONFIGURATION_BUILD_DIR}"
      end
    end

    def patch_embed_scripts!(installer)
      return unless active?

      shared_dir_mode = uses_shared_products_dir?(installer)

      installer.aggregate_targets.each do |aggregate_target|
        # Only patch host targets that actually include react-native-compdfkit-pdf.
        includes_compdfkit = aggregate_target.pod_targets.any? { |pt| pt.name == "react-native-compdfkit-pdf" }
        next unless includes_compdfkit

        script_path = aggregate_target.embed_frameworks_script_path
        if script_path && File.exist?(script_path)
          patch_frameworks_script(script_path, shared_dir_mode: shared_dir_mode)
          patch_output_xcfilelists(aggregate_target)
        end

        patch_shared_build_dir_xcconfigs(aggregate_target) if shared_dir_mode
      end
    end

    private

    def uses_shared_products_dir?(installer)
      target = installer.pods_project.targets.find { |t| t.name == "react-native-compdfkit-pdf" }
      return false unless target

      target.build_configurations.any? do |config|
        dir = config.build_settings["CONFIGURATION_BUILD_DIR"].to_s
        !dir.empty? && !dir.include?("react-native-compdfkit-pdf")
      end
    end

    def patch_shared_build_dir_xcconfigs(aggregate_target)
      old_dir = "${PODS_CONFIGURATION_BUILD_DIR}/react-native-compdfkit-pdf"
      new_dir = "${PODS_CONFIGURATION_BUILD_DIR}"

      aggregate_target.xcconfigs.each_key do |config_name|
        xcconfig_path = aggregate_target.xcconfig_path(config_name)
        next unless xcconfig_path && File.exist?(xcconfig_path)

        content = File.read(xcconfig_path)
        next unless content.include?(old_dir)

        File.write(xcconfig_path, content.gsub(old_dir, new_dir))
      end
    end

    def env_value(name)
      val = ENV[name]
      return nil if val.nil?

      stripped = val.strip
      stripped.empty? ? nil : stripped
    end

    def patch_frameworks_script(script_path, shared_dir_mode: false)
      content = File.read(script_path)
      updated = content

      if shared_dir_mode
        updated = updated.gsub(
          "react-native-compdfkit-pdf/react_native_compdfkit_pdf.framework",
          "react_native_compdfkit_pdf.framework"
        )
      end

      unless updated.include?(EMBED_MARKER_BEGIN)
        wait_anchor = "if [ \"${COCOAPODS_PARALLEL_CODE_SIGN}\" == \"true\" ]; then\n  wait\nfi"
        updated =
          if updated.include?(wait_anchor)
            updated.sub(wait_anchor, "#{EMBED_SCRIPT_BLOCK}\n#{wait_anchor}")
          else
            "#{updated.rstrip}\n\n#{EMBED_SCRIPT_BLOCK}"
          end

        if defined?(Pod::UI)
          Pod::UI.puts "[ComPDFKit SPM] Added automatic framework embed step to #{File.basename(script_path)}"
        end
      end

      File.write(script_path, updated) if updated != content
    end

    def patch_output_xcfilelists(aggregate_target)
      return unless aggregate_target.respond_to?(:embed_frameworks_script_output_files_path)

      aggregate_target.user_build_configurations.keys.each do |config_name|
        list_path = aggregate_target.embed_frameworks_script_output_files_path(config_name)
        next unless list_path && File.exist?(list_path)

        content = File.read(list_path)
        additions = EMBED_FRAMEWORKS.map { |fw| "${TARGET_BUILD_DIR}/${FRAMEWORKS_FOLDER_PATH}/#{fw}" }
                                    .reject { |line| content.include?(line) }
        next if additions.empty?

        File.write(list_path, "#{content.rstrip}\n#{additions.join("\n")}\n")
      end
    end
  end
end

def compdfkit_spm_activate!(spec, version:)
  unless respond_to?(:spm_dependency, true)
    raise Pod::PlainInformative,
          "[ComPDFKit] `spm_dependency` helper is unavailable. " \
          "Please use React Native >= 0.75 (recommended >= 0.76)"
  end

  ComPDFKitSPM.activate!(version)
  spm_dependency(
    spec,
    url: ComPDFKitSPM.package_url,
    requirement: ComPDFKitSPM.requirement,
    products: [ComPDFKitSPM::PRODUCT_NAME]
  )
end

# Hook Pod::Installer once so host Podfiles need zero custom post_install code.
if defined?(Pod::Installer)
  installer_class = Pod::Installer

  unless installer_class.method_defined?(:compdfkit_spm_original_run_podfile_post_install_hooks) ||
         installer_class.private_method_defined?(:compdfkit_spm_original_run_podfile_post_install_hooks)
    post_install_was_private = installer_class.private_method_defined?(:run_podfile_post_install_hooks)
    installer_class.class_eval do
      alias_method :compdfkit_spm_original_run_podfile_post_install_hooks, :run_podfile_post_install_hooks

      define_method(:run_podfile_post_install_hooks) do
        ComPDFKitSPM.verify_no_legacy_pods!(self)
        compdfkit_spm_original_run_podfile_post_install_hooks
        ComPDFKitSPM.configure_shared_build_dir!(self)
      end
    end
    installer_class.send(:private, :run_podfile_post_install_hooks) if post_install_was_private
  end

  post_integrate_supported =
    installer_class.method_defined?(:run_podfile_post_integrate_hooks) ||
    installer_class.private_method_defined?(:run_podfile_post_integrate_hooks)

  if post_integrate_supported &&
     !installer_class.method_defined?(:compdfkit_spm_original_run_podfile_post_integrate_hooks) &&
     !installer_class.private_method_defined?(:compdfkit_spm_original_run_podfile_post_integrate_hooks)
    post_integrate_was_private = installer_class.private_method_defined?(:run_podfile_post_integrate_hooks)
    installer_class.class_eval do
      alias_method :compdfkit_spm_original_run_podfile_post_integrate_hooks, :run_podfile_post_integrate_hooks

      define_method(:run_podfile_post_integrate_hooks) do
        ComPDFKitSPM.patch_embed_scripts!(self)
        compdfkit_spm_original_run_podfile_post_integrate_hooks
      end
    end
    installer_class.send(:private, :run_podfile_post_integrate_hooks) if post_integrate_was_private
  end
end
