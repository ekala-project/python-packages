{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  msrest,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-maps";
  version = "3.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_maps";
    inherit (finalAttrs) version;
    hash = "sha256-OG3DmuG5m7qH23XsJVg3Y2EhoLnNTvb5G45UDkxi6qc=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-common
    azure-mgmt-core
    msrest
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  # Module has no tests

  pythonImportsCheck = [ "azure.mgmt.maps" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Maps Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
