{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  azure-common,
  azure-mgmt-core,
  isodate,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-rdbms";
  version = "10.2.0b9";
  pyproject = true;

  src = fetchPypi {
    pname = "azure-mgmt-rdbms";
    inherit (finalAttrs) version;
    hash = "sha256-YstBVpQ+Z8wvt3lPX1ro4LXa3wNmN7/xuwXDf9Lkmj0=";
    extension = "zip";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
  ];

  # has no tests
  pythonImportsCheck = [ "azure.mgmt.rdbms" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure RDBMS Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
