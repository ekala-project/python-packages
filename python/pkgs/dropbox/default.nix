{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  setuptools-scm,
  requests,
  stone,
}:

buildPythonPackage (finalAttrs: {
  pname = "dropbox";
  version = "12.2.5";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-O34VqGt9LkRXrLa4qePfuCq0t0QVBwwFirtgpyAjgBk=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    requests
    stone
  ];

  pythonImportsCheck = [ "dropbox" ];

  meta = {
    homepage = "https://github.com/dropbox/dropbox-sdk-python";
    description = "Python library for Dropbox's HTTP-based Core and Datastore APIs";
    license = lib.licenses.mit;
  };
})
