{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  # dependencies
  isodate,
  azure-mgmt-core,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-containerinstance";
  version = "11.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_containerinstance";
    inherit (finalAttrs) version;
    hash = "sha256-mzzLDktKK70Fu8Mz3OOoKV9GpG7WWxY3ZJt/uq9EvIY=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-mgmt-core
    typing-extensions
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.containerinstance" ];

  meta = {
    description = "This is the Microsoft Azure Container Instance Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
