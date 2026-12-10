{
  lib,
  fetchPypi,
  buildPythonPackage,
  poetry-core,
  pycryptodomex,
  requests,
}:

buildPythonPackage (finalAttrs: {
  pname = "gpsoauth";
  version = "3.0.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-v66Ea2wxBAY+rM3yV6thxttpY+RmQVvfH3sNN2rDUBQ=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    pycryptodomex
    requests
  ];

  pythonImportsCheck = [ "gpsoauth" ];

  meta = {
    description = "Library for Google Play Services OAuth";
    homepage = "https://github.com/simon-weber/gpsoauth";
    license = lib.licenses.mit;
  };
})
