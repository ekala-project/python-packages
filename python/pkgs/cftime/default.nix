{
  lib,
  buildPythonPackage,
  cython,
  fetchPypi,
  # build-system
  setuptools,
  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "cftime";
  version = "1.6.7";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-+l9ql9wP1nsuO72MnN71+E+uJFK8Z3754kmBXKCXsTY=";
  };

  build-system = [ setuptools ];

  nativeBuildInputs = [
    cython
    numpy
  ];

  dependencies = [ numpy ];
  pythonImportsCheck = [ "cftime" ];

  meta = {
    description = "Time-handling functionality from netcdf4-python";
    homepage = "https://github.com/Unidata/cftime";
    license = lib.licenses.mit;
  };
})
