{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  gibberish-detector,
  mock,
  pkgs,
  pyahocorasick,
  pyyaml,
  requests,
  responses,
  setuptools,
  unidiff,
}:

buildPythonPackage (finalAttrs: {
  pname = "bc-detect-secrets";
  version = "1.5.55";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "bridgecrewio";
    repo = "detect-secrets";
    tag = finalAttrs.version;
    hash = "sha256-ga3XOfDxX4+7m+GrywNEmWxIHX1TBJ5h3m1HWd9oIe0=";
  };

  build-system = [ setuptools ];

  dependencies = [
    pyyaml
    requests
    unidiff
  ];

  optional-dependencies = {
    word_list = [ pyahocorasick ];
    gibberish = [ gibberish-detector ];
  };
  pythonImportsCheck = [ "detect_secrets" ];

  meta = {
    description = "Tool to detect secrets in the code";
    homepage = "https://github.com/bridgecrewio/detect-secrets";
    license = lib.licenses.asl20;
  };
})
