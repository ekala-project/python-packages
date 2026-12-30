{
  lib,
  azure-core,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  isodate,
  typing-extensions,
  yarl,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-data-tables";
  version = "12.7.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_data_tables";
    inherit (finalAttrs) version;
    hash = "sha256-sU/JSjIjooNf9WiOF9jhB7J8fNfEEUE48qyBNzcjcF0=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-core
    isodate
    typing-extensions
    yarl
  ];

  # Module has no tests

  pythonImportsCheck = [ "azure.data.tables" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "NoSQL data storage service that can be accessed from anywhere";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
