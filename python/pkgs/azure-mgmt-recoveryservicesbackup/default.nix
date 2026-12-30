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
  pname = "azure-mgmt-recoveryservicesbackup";
  version = "11.2.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_recoveryservicesbackup";
    inherit (finalAttrs) version;
    hash = "sha256-yb3fqY2oKrbYeYzigRKyl/6tIS8j/rhy9MPfYdXkdOo=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    isodate
    msrest
  ];

  # Module has no tests

  pythonImportsCheck = [ "azure.mgmt.recoveryservicesbackup" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Recovery Services Backup Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
