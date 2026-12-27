{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  setuptools-scm,
  unittestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "apted";
  version = "1.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "JoaoFelipe";
    repo = "apted";
    rev = "${finalAttrs.version}";
    hash = "sha256-p/PQSEVm+xI/gOOjVcCJWCv2s4Pkc0GIGy2Wl/bd9os=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];
  pythonImportsCheck = [ "apted" ];
  nativeCheckInputs = [ unittestCheckHook ];

  meta = {
    description = "APTED algorithm for the Tree Edit Distance";
    homepage = "https://github.com/JoaoFelipe/apted";
    license = lib.licenses.mit;
  };
})
