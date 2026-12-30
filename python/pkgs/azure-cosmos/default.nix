{
  lib,
  azure-core,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-cosmos";
  version = "4.17.2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_cosmos";
    inherit (finalAttrs) version;
    hash = "sha256-N1TASZzTpZ7sEtj326yRmB7LHdfKSYLN5d+wBBQk2M0=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    typing-extensions
  ];

  pythonNamespaces = [ "azure" ];

  # Requires an active Azure Cosmos service

  pythonImportsCheck = [ "azure.cosmos" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Azure Cosmos DB API";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/cosmos/azure-cosmos";
    license = lib.licenses.mit;
  };
})
