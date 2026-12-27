{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytestCheckHook,
  pytest-cov-stub,
  hatchling,
  hatch-vcs,
  scipy,
  pandas,
  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "biocutils";
  version = "0.5.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "BiocPy";
    repo = "BiocUtils";
    tag = finalAttrs.version;
    hash = "sha256-RcGRU8LLM5nWdUhxJ1Oijj74T8p9r29H3lQ+D+CLIsg=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [ numpy ];

  nativeCheckInputs = [
    pytest-cov-stub
    pytestCheckHook
    pandas
    scipy
  ];

  pythonImportsCheck = [ "biocutils" ];

  meta = {
    description = "Miscellaneous utilities for BiocPy, mostly to mimic base functionality in R";
    homepage = "https://github.com/BiocPy/BiocUtils";
    license = lib.licenses.mit;
  };
})
