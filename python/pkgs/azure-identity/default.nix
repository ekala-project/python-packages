{
  lib,
  buildPythonPackage,
  fetchPypi,
  azure-core,
  cryptography,
  msal,
  msal-extensions,
  typing-extensions,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-identity";
  version = "1.27.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_identity";
    inherit (finalAttrs) version;
    hash = "sha256-J/K6sLErFZEo6p2MO0r+tLFSVPBC2JNfAx+VOydFTiM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    cryptography
    msal
    msal-extensions
    typing-extensions
  ];

  # msal in this package set lags behind upstream's lower bound
  pythonRelaxDeps = [ "msal" ];

  pythonImportsCheck = [ "azure.identity" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Identity Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/identity/azure-identity";
    license = lib.licenses.mit;
  };
})
