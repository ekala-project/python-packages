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
  pname = "azure-mgmt-monitor";
  version = "8.0.0b3";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_monitor";
    inherit (finalAttrs) version;
    hash = "sha256-Nk26yjMNW+OJx9+Fdcp0KTzSv+VEV2fhm0ExcNolOaI=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-common
    azure-mgmt-core
  ];

  pythonNamespaces = [ "azure.mgmt" ];

  # Module has no tests

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Monitor Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
