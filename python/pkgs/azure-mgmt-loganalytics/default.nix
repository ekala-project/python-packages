{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  azure-mgmt-core,
  isodate,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-loganalytics";
  version = "14.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_loganalytics";
    inherit (finalAttrs) version;
    hash = "sha256-0ayV66IqBZATeVWspAwl0H5ZBIFWOZv8OATXjhkPAks=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.loganalytics" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Log Analytics Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
