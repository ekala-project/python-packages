{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  isodate,
  typing-extensions,
  azure-common,
  azure-mgmt-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-devtestlabs";
  version = "9.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_devtestlabs";
    inherit (finalAttrs) version;
    hash = "sha256-wdDN1joIwtp4stF8mFtJCo9dJhfQgi94UzLX2ukYLAM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    typing-extensions
    azure-common
    azure-mgmt-core
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  pythonImportsCheck = [ "azure.mgmt.devtestlabs" ];

  # has no tests

  meta = {
    description = "This is the Microsoft Azure DevTestLabs Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
