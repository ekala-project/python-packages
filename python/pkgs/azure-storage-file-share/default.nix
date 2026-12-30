{
  lib,
  azure-core,
  buildPythonPackage,
  cryptography,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-storage-file-share";
  version = "12.28.0b1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_storage_file_share";
    inherit (finalAttrs) version;
    hash = "sha256-afSYGe0A7bOvPNrG1h6IB16MEcsoeYAM7hUQt9tSf0I=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    cryptography
    isodate
    typing-extensions
  ];

  optional-dependencies = {
    aio = [ azure-core ] ++ azure-core.optional-dependencies.aio;
  };

  # Tests require checkout from monorepo

  pythonImportsCheck = [
    "azure.core"
    "azure.storage"
  ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure File Share Storage Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/storage/azure-storage-file-share";
    license = lib.licenses.mit;
  };
})
