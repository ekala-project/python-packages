{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  isodate,
  azure-mgmt-core,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-sql";
  version = "5.0.0b2";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_sql";
    inherit (finalAttrs) version;
    hash = "sha256-ifPodQ89xxSMUUqwPxmNn74qIxukxLjZ/seFUZi6AO8=";
  };

  build-system = [ setuptools ];

  dependencies = [
    isodate
    azure-mgmt-core
    typing-extensions
  ];

  # has no tests

  pythonImportsCheck = [ "azure.mgmt.sql" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure SQL Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
