{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  setuptools,
  prettytable,
}:

buildPythonPackage (finalAttrs: {
  pname = "chispa";
  version = "0.12.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "MrPowers";
    repo = "chispa";
    tag = "v${finalAttrs.version}";
    hash = "sha256-pM+K7DMurFD9jKqwNwNUzU9K9ZlDOfaB1+cSXITx7bc=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    setuptools
    prettytable
  ];

  # Tests require a spark installation

  # pythonImportsCheck needs spark installation

  meta = {
    description = "PySpark test helper methods with beautiful error messages";
    homepage = "https://github.com/MrPowers/chispa";
    license = lib.licenses.mit;
  };
})
