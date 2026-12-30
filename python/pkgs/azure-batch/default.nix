{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  azure-core,
  isodate,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-batch";
  version = "16.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_batch";
    inherit (finalAttrs) version;
    hash = "sha256-fczFqmhp8QykZsFZr6KBnWv2RV1mFL2Dbhl0FYysotE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    isodate
    typing-extensions
  ];

  # Module has no tests

  pythonImportsCheck = [ "azure.batch" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Batch Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/batch/azure-batch";
    license = lib.licenses.mit;
  };
})
