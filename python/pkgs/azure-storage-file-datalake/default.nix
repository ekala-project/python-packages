{
  lib,
  azure-core,
  azure-storage-blob,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-storage-file-datalake";
  version = "12.27.0b1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_storage_file_datalake";
    inherit (finalAttrs) version;
    hash = "sha256-6C8KaIpctk/GQACL1ZU7907npj+xNS+SpRsbjT8WTCg=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    azure-storage-blob
    isodate
    typing-extensions
  ];

  optional-dependencies = {
    aio = [ azure-core ] ++ azure-core.optional-dependencies.aio;
  };

  pythonImportsCheck = [ "azure.storage.filedatalake" ];

  # Tests are only available in mono repo

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure File DataLake Storage Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/storage/azure-storage-file-datalake";
    license = lib.licenses.mit;
  };
})
