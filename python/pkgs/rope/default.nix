{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "rope";
  version = "1.16.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-OWiW/oL1jA86+OiGRhvnfmV0bkNlvMDPz+JafABxWKI=";
  };

  build-system = [ setuptools ];

  pythonRemoveDeps = [ "pytoolconfig" ];

  pythonImportsCheck = [ "rope" ];

  meta = {
    description = "Python refactoring library";
    homepage = "https://github.com/python-rope/rope";
    license = lib.licenses.gpl3Plus;
  };
})
