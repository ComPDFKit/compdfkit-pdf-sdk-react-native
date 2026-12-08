const { createRunOncePlugin, withPodfile } = require("@expo/config-plugins");
const {
  mergeContents,
  removeContents,
} = require("@expo/config-plugins/build/utils/generateCode");

const { resolveOptions } = require("./options");
const { getPackageVersion } = require("./version");

const PACKAGE_NAME = "@compdfkit_pdf_sdk/react_native";
const LEGACY_PODS_TAG = "compdfkit-react-native-ios-pods";
const SPM_ENV_TAG = "compdfkit-react-native-ios-spm";

function escapeRubySingleQuoted(value) {
  return value.replace(/\\/g, "\\\\").replace(/'/g, "\\'");
}

function getSpmEnvLines(options) {
  const lines = [];
  if (options.spmPath) {
    lines.push(
      `ENV['COMPDFKIT_IOS_SPM_PATH'] ||= '${escapeRubySingleQuoted(options.spmPath)}'`
    );
  }
  if (options.spmUrl) {
    lines.push(
      `ENV['COMPDFKIT_IOS_SPM_URL'] ||= '${escapeRubySingleQuoted(options.spmUrl)}'`
    );
  }
  if (options.spmBranch) {
    lines.push(
      `ENV['COMPDFKIT_IOS_SPM_BRANCH'] ||= '${escapeRubySingleQuoted(options.spmBranch)}'`
    );
  }
  if (options.version) {
    lines.push(
      `ENV['COMPDFKIT_IOS_SPM_VERSION'] ||= '${escapeRubySingleQuoted(options.version)}'`
    );
  }
  return lines.join("\n");
}

function updatePodfileContents(src, options) {
  // Always strip legacy CocoaPods pod lines injected by earlier plugin versions
  // to prevent duplicate framework / "Multiple commands produce" errors.
  let contents = removeContents({
    tag: LEGACY_PODS_TAG,
    src,
  }).contents;

  const envLines = getSpmEnvLines(options);
  if (!envLines) {
    return removeContents({
      tag: SPM_ENV_TAG,
      src: contents,
    }).contents;
  }

  const anchor = /platform\s+:ios\b|use_expo_modules!/;
  if (!anchor.test(contents)) {
    throw new Error(
      `[${PACKAGE_NAME}] Failed to update ios/Podfile: could not find a "platform :ios" or "use_expo_modules!" anchor.`
    );
  }

  return mergeContents({
    tag: SPM_ENV_TAG,
    src: contents,
    newSrc: envLines,
    anchor,
    offset: 0,
    comment: "#",
  }).contents;
}

const withComPDFKitIOS = (config, userOptions) => {
  const options = resolveOptions(userOptions);

  return withPodfile(config, (podfileConfig) => {
    podfileConfig.modResults.contents = updatePodfileContents(
      podfileConfig.modResults.contents,
      options
    );
    return podfileConfig;
  });
};

module.exports = createRunOncePlugin(
  withComPDFKitIOS,
  PACKAGE_NAME,
  getPackageVersion()
);
module.exports.updatePodfileContents = updatePodfileContents;
