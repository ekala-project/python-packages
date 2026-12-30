{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "param";
  version = "2.6.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-I7Nvpcz0/GXW2KTfuxfkqyQOSAjzOtP4Du2GAuOssoI=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonImportsCheck = [ "param" ];

  meta = {
    homepage = "https://param.holoviz.org/";
    description = "Declarative Python programming using Parameters";
    license = lib.licenses.bsd3;
  };
})
