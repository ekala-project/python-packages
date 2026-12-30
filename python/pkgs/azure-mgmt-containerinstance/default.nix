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
  version = "12.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_containerinstance";
    inherit (finalAttrs) version;
    hash = "sha256-ldK8LeaRmyPU+8M/pWZXWbAQ6gu1UOuV0Ise64DZWR4=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-mgmt-core
    typing-extensions
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.containerinstance" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Container Instance Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
