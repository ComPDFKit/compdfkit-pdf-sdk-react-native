const {
  createRunOncePlugin,
  withProjectBuildGradle,
} = require('@expo/config-plugins');
const {
  mergeContents,
  removeContents,
} = require('@expo/config-plugins/build/utils/generateCode');

const { getPackageVersion } = require('./version');

const PACKAGE_NAME = '@compdfkit_pdf_sdk/react_native';
const ANDROID_MAVEN_TAG = 'compdfkit-react-native-android-maven';
const COMPDF_MAVEN_RELEASES_URL =
  'https://maven.compdf.com/repository/maven-releases/';

function getMavenRepoSnippet(language) {
  if (language === 'kt') {
    return [
      '    maven {',
      `      url = uri("${COMPDF_MAVEN_RELEASES_URL}")`,
      '      content {',
      '        includeGroup("com.compdf")',
      '      }',
      '    }',
    ].join('\n');
  }

  return [
    '    maven {',
    `      url '${COMPDF_MAVEN_RELEASES_URL}'`,
    '      content {',
    "        includeGroup 'com.compdf'",
    '      }',
    '    }',
  ].join('\n');
}

function updateProjectBuildGradleContents(src, language = 'groovy') {
  // 先移除旧的托管片段，保证重复 prebuild 时幂等且能平滑更新配置
  const cleaned = removeContents({
    tag: ANDROID_MAVEN_TAG,
    src,
  }).contents;

  // 若宿主工程已手动配置公司 Maven 仓库，则不重复注入
  if (cleaned.includes(COMPDF_MAVEN_RELEASES_URL)) {
    return cleaned;
  }

  const allprojectsMatch = /\ballprojects\s*\{/.exec(cleaned);
  if (!allprojectsMatch) {
    throw new Error(
      `[${PACKAGE_NAME}] Failed to update android/build.gradle: could not find an "allprojects {" block.`
    );
  }

  const splitIndex = allprojectsMatch.index;
  const beforeAllprojects = cleaned.slice(0, splitIndex);
  const fromAllprojects = cleaned.slice(splitIndex);

  if (!/repositories\s*\{/.test(fromAllprojects)) {
    throw new Error(
      `[${PACKAGE_NAME}] Failed to update android/build.gradle: could not find a "repositories {" block inside "allprojects".`
    );
  }

  const updatedFromAllprojects = mergeContents({
    tag: ANDROID_MAVEN_TAG,
    src: fromAllprojects,
    newSrc: getMavenRepoSnippet(language),
    anchor: /repositories\s*\{/,
    offset: 1,
    comment: '//',
  }).contents;

  return beforeAllprojects + updatedFromAllprojects;
}

const withComPDFKitAndroid = (config) => {
  return withProjectBuildGradle(config, (gradleConfig) => {
    gradleConfig.modResults.contents = updateProjectBuildGradleContents(
      gradleConfig.modResults.contents,
      gradleConfig.modResults.language
    );
    return gradleConfig;
  });
};

module.exports = createRunOncePlugin(
  withComPDFKitAndroid,
  `${PACKAGE_NAME}-android`,
  getPackageVersion()
);
module.exports.COMPDF_MAVEN_RELEASES_URL = COMPDF_MAVEN_RELEASES_URL;
module.exports.updateProjectBuildGradleContents =
  updateProjectBuildGradleContents;
