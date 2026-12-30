{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  msrest,
  azure-common,
  azure-mgmt-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-managementpartner";
  version = "1.1.0b1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure-mgmt-managementpartner";
    inherit (finalAttrs) version;
    hash = "sha256-e9FIqhcA/GMqcPYOgiz/ZJvKUGIQOlmyDGiBmNaSpMc=";
    extension = "zip";
  };

  build-system = [ setuptools ];

  dependencies = [
    msrest
    azure-common
    azure-mgmt-core
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.managementpartner" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure ManagementPartner Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
