{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  pytestCheckHook,
  charset-normalizer,
}:

buildPythonPackage (finalAttrs: {
  pname = "aeidon";
  version = "2.0.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "otsaloma";
    repo = "gaupol";
    tag = finalAttrs.version;
    hash = "sha256-qGoVCknjz2rLvS7TZrXvbCtYrtmtQA3e2Tnd5Wb9Dh4=";
  };

  build-system = [ hatchling ];

  dependencies = [ charset-normalizer ];

  nativeCheckInputs = [ pytestCheckHook ];

  enabledTestPaths = [ "aeidon/test" ];

  disabledTests = [
    # requires gspell to work with gobject introspection
    "test_spell"
  ];

  pythonImportsCheck = [ "aeidon" ];

  meta = {
    description = "Reading, writing and manipulationg text-based subtitle files";
    homepage = "https://github.com/otsaloma/gaupol";
    license = lib.licenses.gpl3Plus;
  };

})
