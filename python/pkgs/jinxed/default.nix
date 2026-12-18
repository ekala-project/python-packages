{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "jinxed";
  version = "2.1.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-r39nuOX+YFWuXOTyTJU3+Sz6juWimmgyhM9Vj7HR7ug=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "jinxed" ];

  meta = {
    description = "Jinxed Terminal Library, a pure-Python implementation of terminfo";
    homepage = "https://github.com/Rockhopper-Technologies/jinxed";
    license = lib.licenses.mpl20;
  };
})
