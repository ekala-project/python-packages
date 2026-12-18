{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "kdl-py";
  version = "1.5.1";
  pyproject = true;

  src = fetchPypi {
    pname = "kdl_py";
    inherit (finalAttrs) version;
    hash = "sha256-byTK6z+jft4Ip5ac1JsBWubtUtZQKfYmygHI41k5EQU=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "kdl" ];

  checkPhase = ''
    runHook preCheck

    python tests/run.py

    runHook postCheck
  '';

  meta = {
    description = "Parser for the KDL language";
    homepage = "https://github.com/tabatkins/kdlpy";
    license = lib.licenses.mit;
    mainProgram = "kdlreformat";
  };
})
