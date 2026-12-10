{
  lib,
  fetchPypi,
  buildPythonPackage,
  cython,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "cwcwidth";
  version = "0.1.13";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-qqrhYpC+G+tFFRYBrRxHPbQMTkG4OAdqkl3tjx5qrj8=";
  };

  build-system = [
    cython
    setuptools
  ];

  pythonImportsCheck = [ "cwcwidth" ];

  meta = {
    description = "Python bindings for wc(s)width";
    homepage = "https://github.com/sebastinas/cwcwidth";
    license = lib.licenses.mit;
  };
})
