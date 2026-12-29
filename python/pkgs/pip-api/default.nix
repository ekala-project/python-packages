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
  version = "0.0.34";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "di";
    repo = "pip-api";
    tag = finalAttrs.version;
    hash = "sha256-nmCP4hp+BsD80OBjerOu+QTBBExGHvn/v19od4V3ncI=";
  };

  # sre_constants was removed in Python 3.15
  postPatch = ''
    substituteInPlace pip_api/_vendor/pyparsing.py \
      --replace-fail "import sre_constants" "import re._constants as sre_constants"
  '';

  build-system = [ setuptools ];

  dependencies = [ pip ];
  pythonImportsCheck = [ "pip_api" ];
  meta = {
    description = "Importable pip API";
    homepage = "https://github.com/di/pip-api/";
    license = lib.licenses.mit;
  };
})
