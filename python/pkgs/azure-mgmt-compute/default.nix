{
  lib,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-compute";
  version = "39.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_compute";
    inherit (finalAttrs) version;
    hash = "sha256-O2ocmu0T7bruGlT5CbIrx3aHUZTKDQlrq0aNdKJ83Ic=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  # Module has no tests

  pythonImportsCheck = [ "azure.mgmt.compute" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Compute Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/compute/azure-mgmt-compute";
    license = lib.licenses.mit;
  };
})
