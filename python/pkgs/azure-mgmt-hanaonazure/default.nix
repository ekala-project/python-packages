{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  isodate,
  azure-mgmt-core,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-hanaonazure";
  version = "1.1.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_hanaonazure";
    inherit (finalAttrs) version;
    hash = "sha256-XxWhF8vB5ujNZFxjlNa9f7yOm8IKzOyxpqrdW8ZB5hA=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-mgmt-core
    typing-extensions
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.hanaonazure" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure SAP Hana on Azure Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
