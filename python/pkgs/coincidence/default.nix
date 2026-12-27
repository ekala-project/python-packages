{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytest,
  pytest-regressions,
  typing-extensions,
  whey,
}:

buildPythonPackage (finalAttrs: {
  pname = "coincidence";
  version = "0.7.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-coincidence";
    repo = "coincidence";
    tag = "v${finalAttrs.version}";
    hash = "sha256-0WeZpOc7Pz927qYWflWTeIkYMd/36rMuZVlzMfyK5nU=";
  };

  build-system = [ whey ];

  pythonRelaxDeps = [
    "pytest"
    "pytest-regressions"
  ];

  buildInputs = [ pytest ];

  dependencies = [
    pytest-regressions
    typing-extensions
  ];

  pythonImportsCheck = [ "coincidence" ];

  meta = {
    description = "Helper functions for pytest";
    homepage = "https://github.com/python-coincidence/coincidence";
    license = lib.licenses.mit;
  };
})
