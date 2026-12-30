{
  buildPythonPackage,
  fetchPypi,
  lib,
  setuptools,

  # pythonPackages
  azure-nspkg,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-keyvault-nspkg";
  version = "1.0.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    extension = "zip";
    hash = "sha256-rGi4iqucbK9Uoj2iodHHGNdSC65a3/BN0KdDIoJptkE=";
  };

  build-system = [ setuptools ];

  dependencies = [ azure-nspkg ];

  # Just a namespace package, no tests exist:
  #   https://github.com/Azure/azure-sdk-for-python/blob/master/sdk/keyvault/tests.yml

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure Key Vault Namespace Package [Internal]";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
