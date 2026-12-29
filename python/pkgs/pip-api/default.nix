{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pip,
  pretend,
  setuptools,
  virtualenv,
}:

buildPythonPackage (finalAttrs: {
  pname = "pip-api";
  version = "0.0.35";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "di";
    repo = "pip-api";
    tag = finalAttrs.version;
    hash = "sha256-SAwpDwIapifLU8VEaf1JL9psO5h6/pVo8BrH40EFxuc=";
  };

  build-system = [ setuptools ];

  dependencies = [ pip ];
  pythonImportsCheck = [ "pip_api" ];
  meta = {
    description = "Importable pip API";
    homepage = "https://github.com/di/pip-api/";
    license = lib.licenses.mit;
  };
})
