{
  lib,
  buildPythonPackage,
  fetchPypi,
  msrest,
  azure-common,
  azure-mgmt-core,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-iotcentral";
  version = "10.0.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure-mgmt-iotcentral";
    inherit (finalAttrs) version;
    hash = "sha256-A2Z1OliISVHeVVSHJFOwsygaAUf9Lcl87ASKWJ8IxuQ=";
    extension = "zip";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    msrest
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.iotcentral" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure IoTCentral Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
