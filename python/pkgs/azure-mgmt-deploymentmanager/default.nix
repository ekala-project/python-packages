{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  msrest,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-deploymentmanager";
  version = "1.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure-mgmt-deploymentmanager";
    inherit (finalAttrs) version;
    extension = "zip";
    hash = "sha256-m623aGFyCRScM+aMouWcNbHT0RQn4paYcvLiNuFO7ng=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    msrest
  ];

  # no tests included

  pythonImportsCheck = [
    "azure.common"
    "azure.mgmt.deploymentmanager"
  ];

  meta = {
    description = "Microsoft Azure Deployment Manager Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/deploymentmanager/azure-mgmt-deploymentmanager";
    license = lib.licenses.mit;
  };
})
