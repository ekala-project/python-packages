{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  kdl-py,
}:

buildPythonPackage (finalAttrs: {
  pname = "railroad-diagrams";
  version = "4.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "railroad_diagrams";
    inherit (finalAttrs) version;
    hash = "sha256-XHeQtehvTMPRKFWM3wYVdnWLPBR4u+9ZfzdCozQCZAA=";
  };

  build-system = [ setuptools ];

  dependencies = [ kdl-py ];

  pythonImportsCheck = [ "railroad" ];

  meta = {
    description = "Module to generate SVG railroad syntax diagrams";
    homepage = "https://github.com/tabatkins/railroad-diagrams";
    license = lib.licenses.cc0;
  };
})
