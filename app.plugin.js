const withComPDFKitAndroid = require('./plugin/src/withComPDFKitAndroid');
const withComPDFKitIOS = require('./plugin/src/withComPDFKitIOS');

module.exports = function withComPDFKit(config, options) {
  config = withComPDFKitAndroid(config, options);
  config = withComPDFKitIOS(config, options);
  return config;
};
