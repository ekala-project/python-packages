{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  azure-mgmt-core,
  isodate,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-consumption";
  version = "11.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_consumption";
    inherit (finalAttrs) version;
    hash = "sha256-r+Yt+simHjuAqm+hU22XsNn2sGzHAQhn0pD8EEepxHE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  pythonImportsCheck = [ "azure.mgmt.consumption" ];

  # has no tests

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Consumption Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
