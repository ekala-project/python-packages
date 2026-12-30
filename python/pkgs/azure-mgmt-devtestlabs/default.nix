{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  isodate,
  typing-extensions,
  azure-common,
  azure-mgmt-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-devtestlabs";
  version = "10.0.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_devtestlabs";
    inherit (finalAttrs) version;
    hash = "sha256-Pw5kQOXuqVOYDBOagMkadZCU2HufeUyHx8KYJhRS5Qk=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    typing-extensions
    azure-common
    azure-mgmt-core
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  pythonImportsCheck = [ "azure.mgmt.devtestlabs" ];

  # has no tests

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure DevTestLabs Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
