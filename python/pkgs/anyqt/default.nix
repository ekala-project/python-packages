{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "anyqt";
  version = "0.2.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ales-erjavec";
    repo = "anyqt";
    tag = finalAttrs.version;
    hash = "sha256-cRufZXy7mc3Yave8gCMhZnlcmNv1hpj0YOAgIcYJRJg=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "AnyQt" ];

  meta = {
    description = "PyQt/PySide compatibility layer";
    homepage = "https://github.com/ales-erjavec/anyqt";
    license = lib.licenses.gpl3Only;
  };
})
