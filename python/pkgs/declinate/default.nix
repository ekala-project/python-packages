{
  lib,
  buildPythonPackage,
  fetchFromGitLab,

  # build-system
  setuptools,
  setuptools-scm,

  # dependencies
  typing-extensions,

  # nativeCheckInputs
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "declinate";
  version = "0.0.7";
  pyproject = true;

  src = fetchFromGitLab {
    owner = "ternaris";
    repo = "declinate";
    tag = "v${finalAttrs.version}";
    hash = "sha256-GkIg9PcH3VexwFdHLLDiM3yQfV8ryyBMprBNUSAC2L0=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  # ty is not packaged and is not used at runtime by the library
  pythonRemoveDeps = [ "ty" ];

  dependencies = [
    typing-extensions
  ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  pythonImportsCheck = [
    "declinate"
  ];

  meta = {
    description = "Command line interface generator";
    homepage = "https://gitlab.com/ternaris/declinate";
    license = lib.licenses.asl20;
  };
})
