{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-iothub";
  version = "5.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_iothub";
    inherit (finalAttrs) version;
    hash = "sha256-WPLCSTjBlbMsBaKaOKw64WH01Le6aI4Pd1JfooXKJds=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
  ];

  # Module has no tests

  pythonImportsCheck = [ "azure.mgmt.iothub" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure IoTHub Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/iothub/azure-mgmt-iothub";
    license = lib.licenses.mit;
  };
})
