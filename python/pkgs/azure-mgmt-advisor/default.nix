{
  lib,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-advisor";
  version = "10.0.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_advisor";
    inherit (finalAttrs) version;
    hash = "sha256-Gg11hB4K5Eb4C2dzJYqLQTDzjkxWBpVcV8UUaQ3ekhE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  pythonImportsCheck = [ "azure.mgmt.advisor" ];

  # Module has no tests

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Advisor Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
