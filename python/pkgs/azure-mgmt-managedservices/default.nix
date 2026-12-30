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
  version = "7.0.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_managedservices";
    inherit (finalAttrs) version;
    hash = "sha256-s5ymbvRrbXniPnoZXpoDFBg42tSHmsZVcAQV45/wdnU=";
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

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Managed Services Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/managedservices/azure-mgmt-managedservices";
    license = lib.licenses.mit;
  };
})
