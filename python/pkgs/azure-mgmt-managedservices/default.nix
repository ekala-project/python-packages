{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-managedservices";
  version = "6.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_managedservices";
    inherit (finalAttrs) version;
    hash = "sha256-KnApRiVPvcY6wssKrWo0QW0jYEhIhBMGjc7EJpM6BIM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  # no tests included

  pythonImportsCheck = [
    "azure.common"
    "azure.mgmt.managedservices"
  ];

  meta = {
    description = "Microsoft Azure Managed Services Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/managedservices/azure-mgmt-managedservices";
    license = lib.licenses.mit;
  };
})
