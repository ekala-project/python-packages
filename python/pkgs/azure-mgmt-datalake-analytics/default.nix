{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  msrestazure,
  azure-common,
  azure-mgmt-core,
  azure-mgmt-datalake-nspkg,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-datalake-analytics";
  version = "0.6.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    extension = "zip";
    hash = "sha256-DWTEaJpn1hOOuf+6/y7aK6zn0wuEZAFnMYPctCcU3o8=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    azure-mgmt-datalake-nspkg
    msrestazure
  ];

  pythonNamespaces = [ "azure.mgmt.datalake" ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.datalake.analytics" ];

  meta = {
    description = "This is the Microsoft Azure Data Lake Analytics Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
