{
  lib,
  azure-core,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-eventhub";
  version = "41.10.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Azure";
    repo = "azure-sdk-for-python";
    tag = "azure-mgmt-containerservice_${finalAttrs.version}";
    hash = "sha256-T6CpEjnHz43h9l3ogmTqAAVaoTdkS+0Svz0SOnwvNCM=";
  };

  sourceRoot = "${finalAttrs.src.name}/sdk/eventhub/azure-eventhub";

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    typing-extensions
  ];

  # too complicated to set up
  pythonImportsCheck = [
    "azure.eventhub"
    "azure.eventhub.aio"
  ];

  passthru = {
    ekapkgs-update.include-prereleases = true;
  };

  meta = {
    description = "Microsoft Azure Event Hubs Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/eventhub/azure-eventhub";
    license = lib.licenses.mit;
  };
})
