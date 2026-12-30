{
  lib,
  buildPythonPackage,
  fetchPypi,
  azure-common,
  azure-mgmt-core,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-containerregistry";
  version = "16.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_containerregistry";
    inherit (finalAttrs) version;
    hash = "sha256-UpwE3rPONXXarR0OtDgVdqNQxMgSXELBd0Rq50RAY6o=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  # no tests included

  pythonImportsCheck = [
    "azure.common"
    "azure.mgmt.containerregistry"
  ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Container Registry Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/containerregistry/azure-mgmt-containerregistry";
    license = lib.licenses.mit;
  };
})
