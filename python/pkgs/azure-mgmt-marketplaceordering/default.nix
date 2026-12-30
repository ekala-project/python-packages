{
  lib,
  buildPythonPackage,
  fetchPypi,
  isodate,
  typing-extensions,
  azure-common,
  azure-mgmt-core,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-marketplaceordering";
  version = "1.2.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_marketplaceordering";
    inherit (finalAttrs) version;
    hash = "sha256-6jyBUh22/dPpeff3tG0OIpJeVStDPpoaxwcKk7Cu6x4=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    typing-extensions
    azure-common
    azure-mgmt-core
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.marketplaceordering" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Market Place Ordering Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
