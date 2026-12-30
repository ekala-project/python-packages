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
  pname = "azure-storage-queue";
  version = "12.19.0b1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_storage_queue";
    inherit (finalAttrs) version;
    hash = "sha256-sCzYbrpPC5A+pfLYyYwbled9v4lCiOBdSMgs3ebh1aU=";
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

  # has no tests

  pythonImportsCheck = [ "azure.storage.queue" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Client library for Microsoft Azure Storage services containing the queue service APIs";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
