{
  biopython,
  buildPythonPackage,
  colorama,
  fetchFromGitHub,
  hatchling,
  lib,
  numpy,
  pytest-repeat,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "affine-gaps";
  version = "0.2.5";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "gata-bio";
    repo = "affine-gaps";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Nbm79gKuCMqcCWQCjk8O2bbnzXBvby6FB/YhzqeDIJw=";
  };

  build-system = [ hatchling ];

  dependencies = [
    colorama
    numpy
  ];

  pythonImportsCheck = [ "affinegaps" ];

  nativeCheckInputs = [
    biopython
    pytest-repeat
    pytestCheckHook
  ];

  enabledTestPaths = [ "test.py" ];

  meta = {
    homepage = "https://github.com/gata-bio/affine-gaps";
    license = lib.licenses.asl20;
    mainProgram = "affinegaps";
  };
})
