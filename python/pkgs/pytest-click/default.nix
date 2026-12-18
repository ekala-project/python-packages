{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  hatchling,
  pytest,
  click,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-click";
  version = "2.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Stranger6667";
    repo = "pytest-click";
    tag = "v${finalAttrs.version}";
    hash = "sha256-jKTjdFQR/MKn97p8z7iPx6L+enBE4ir61L2WdASbCqA=";
  };

  build-system = [ hatchling ];

  buildInputs = [ pytest ];

  dependencies = [ click ];

  pythonImportsCheck = [ "pytest_click" ];

  meta = {
    description = "Pytest plugin for click";
    homepage = "https://github.com/Stranger6667/pytest-click";
    license = lib.licenses.mit;
  };
})
