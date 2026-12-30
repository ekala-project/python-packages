{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  setuptools-scm,
  versioneer,
  # dependencies
  boltons,
  orjson,
  pyrsistent,
  zope-interface,
}:

buildPythonPackage (finalAttrs: {
  pname = "eliot";
  version = "1.19.1";
  pyproject = true;

  # The GitHub archive uses export-subst (versioneer refnames), so its hash
  # drifts whenever upstream adds tags; the sdist is stable.
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-VOJ0ywW0l0VQU/BUaA50nTS7jmxkDsfm1ayNbufO6gI=";
  };

  build-system = [
    setuptools
    setuptools-scm
    versioneer
  ];

  dependencies = [
    boltons
    orjson
    pyrsistent
    zope-interface
  ];

  pythonImportsCheck = [ "eliot" ];

  meta = {
    description = "Logging library that tells you why it happened";
    homepage = "https://eliot.readthedocs.io";
    mainProgram = "eliot-prettyprint";
    license = lib.licenses.asl20;
  };
})
