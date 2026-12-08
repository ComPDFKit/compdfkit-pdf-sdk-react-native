const { getPackageVersion } = require("./version");

function normalizeString(value) {
  return typeof value === "string" ? value.trim() : "";
}

function resolveOptions(options = {}) {
  const packageVersion = getPackageVersion();
  const requestedVersion = normalizeString(options.version);
  const spmBranch = normalizeString(options.spmBranch);
  const spmUrl = normalizeString(options.spmUrl);
  const spmPath = normalizeString(options.spmPath);

  if (options.useGitPods !== undefined) {
    console.warn(
      "[ComPDFKit] Expo plugin option \"useGitPods\" is deprecated and ignored because iOS dependencies are now resolved via Swift Package Manager."
    );
  }

  if (requestedVersion && requestedVersion !== packageVersion) {
    console.warn(
      `[ComPDFKit] Expo plugin version "${requestedVersion}" does not match package version "${packageVersion}".`
    );
  }

  return {
    version: requestedVersion,
    spmBranch,
    spmUrl,
    spmPath,
  };
}

module.exports = {
  resolveOptions,
};
