{
  lib,
  azure-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-keyvault-administration";
  version = "4.8.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_keyvault_administration";
    inherit (finalAttrs) version;
    hash = "sha256-nfDQlIgCSDSQt8AgWV6u1c1N3xRwYGtler9jspFZGI4=";
  };

  nativeBuildInputs = [ setuptools ];

  dependencies = [
    azure-core
    typing-extensions
    isodate
  ];

  # Tests require checkout from mono-repo

  pythonNamespaces = [ "azure.keyvault" ];

  pythonImportsCheck = [ "azure.keyvault.administration" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Key Vault Administration Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/keyvault/azure-keyvault-administration";
    license = lib.licenses.mit;
  };
})
