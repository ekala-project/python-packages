{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-frontdoor";
  version = "2.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_frontdoor";
    inherit (finalAttrs) version;
    hash = "sha256-wnuMhlKefJXNdlPTk0YJRuodlHga3cM7JBIJ1lhiH2c=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
  ];

  # Tests are only available in mono repo

  pythonImportsCheck = [ "azure.mgmt.frontdoor" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Front Door Service Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/network/azure-mgmt-frontdoor";
    license = lib.licenses.mit;
  };
})
