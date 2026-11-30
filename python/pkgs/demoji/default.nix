{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  uv-build,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "demoji";
  version = "2.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "bsolomon1124";
    repo = "demoji";
    tag = "v${finalAttrs.version}";
    hash = "sha256-MAjIcYD9wCdxk84HLO0qtIeldOnNombooTfcyku5h20=";
  };

  build-system = [ uv-build ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "demoji" ];

  meta = {
    description = "Module to find/replace/remove emojis in text strings";
    homepage = "https://github.com/bsolomon1124/demoji";
    license = lib.licenses.asl20;
  };
})
