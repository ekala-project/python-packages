{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  simple-websocket,
}:

buildPythonPackage (finalAttrs: {
  pname = "python-engineio";
  version = "4.15.2";
  pyproject = true;

  src = fetchPypi {
    pname = "python_engineio";
    inherit (finalAttrs) version;
    hash = "sha256-4OPlIpzAyqWGqXCZww7ppUdFi0665GNfcqbhccgqtJE=";
  };

  build-system = [ setuptools ];

  dependencies = [ simple-websocket ];

  pythonImportsCheck = [ "engineio" ];

  meta = {
    description = "Python based Engine.IO client and server";
    homepage = "https://github.com/miguelgrinberg/python-engineio/";
    license = lib.licenses.mit;
  };
})
