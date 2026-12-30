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
  pname = "azure-storage-blob";
  version = "12.32.0b1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_storage_blob";
    inherit (finalAttrs) version;
    hash = "sha256-1rA81fTr0PMfcwveVOG8YDWv8mLus8JkHifC9vHGfgQ=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    cryptography
    isodate
    typing-extensions
  ];

  # nanoarrow is not packaged; it is only lazily imported to parse
  # Apache Arrow list-blobs responses
  pythonRemoveDeps = [ "nanoarrow" ];

  pythonImportsCheck = [ "azure.storage.blob" ];

  # Module has no tests

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
