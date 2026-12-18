{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  rply,
}:

buildPythonPackage (finalAttrs: {
  pname = "rnc2rng";
  version = "2.9.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-RwhLEOJFK0tqNXP6rfX+M91ILDUQ+mRBqk+mjA1b5yI=";
  };

  build-system = [ setuptools ];

  dependencies = [ rply ];

  pythonImportsCheck = [ "rnc2rng" ];

  meta = {
    description = "Compact to regular syntax conversion library for RELAX NG schemata";
    homepage = "https://github.com/djc/rnc2rng";
    license = lib.licenses.mit;
    mainProgram = "rnc2rng";
  };
})
