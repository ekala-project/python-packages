{
  lib,
  azure-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-appconfiguration";
  version = "1.10.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_appconfiguration";
    inherit (finalAttrs) version;
    hash = "sha256-WTeJkrZ/roadVbOFPCC3AkWS8A0gSf7oUOaV/0dk5n0=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    isodate
  ];

  # Tests are not shipped

  pythonImportsCheck = [ "azure.appconfiguration" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft App Configuration Data Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/appconfiguration/azure-appconfiguration";
    license = lib.licenses.mit;
  };
})
