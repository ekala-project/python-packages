{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "bitarray";
  version = "3.12.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-H4vfJ+6jKrV4PjLT3xBbq0KegJetyV1jB2NSOM+102Y=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "bitarray" ];

  meta = {
    description = "Efficient arrays of booleans";
    homepage = "https://github.com/ilanschnell/bitarray";
    changelog = "https://github.com/ilanschnell/bitarray/raw/${finalAttrs.version}/CHANGE_LOG";
    license = lib.licenses.psfl;
  };
})
