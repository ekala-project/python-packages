{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyspellchecker";
  version = "0.9.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "barrust";
    repo = "pyspellchecker";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7HbVkS5toN34F1iwn5ttxOkYiBg1qB5WofEkAEvwkCs=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "spellchecker" ];

  meta = {
    description = "Pure python spell checking";
    homepage = "https://github.com/barrust/pyspellchecker";
    license = lib.licenses.mit;
  };
})
