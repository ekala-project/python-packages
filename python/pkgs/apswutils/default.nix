{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools_80,

  # dependencies
  apsw,
  fastcore,

  # tests
  pytestCheckHook,
  hypothesis,
}:

buildPythonPackage (finalAttrs: {
  pname = "apswutils";
  version = "0.1.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "AnswerDotAI";
    repo = "apswutils";
    tag = finalAttrs.version;
    hash = "sha256-NIDRHcPr539KkyUOT6ifcDsGcM++68rCu8xTFRyyEb4=";
  };

  build-system = [
    setuptools_80
  ];

  dependencies = [
    apsw
    fastcore
  ];

  nativeCheckInputs = [
    pytestCheckHook
    hypothesis
  ];

  pythonImportsCheck = [
    "apswutils"
  ];

  meta = {
    description = "A fork of sqlite-minutils for apsw";
    homepage = "https://github.com/AnswerDotAI/apswutils";
    license = lib.licenses.asl20;
  };
})
