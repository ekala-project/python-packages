{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatch-vcs,
  hatchling,
  dnspython,
  greenlet,
  six,
}:

buildPythonPackage (finalAttrs: {
  pname = "eventlet";
  version = "0.41.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-iSG+oJV0EUW4oHXg0eozlblRhRKSYlakHqDLYL1X9zs=";
  };

  pythonRelaxDeps = [ "greenlet" ];

  build-system = [
    hatch-vcs
    hatchling
  ];

  dependencies = [
    dnspython
    greenlet
    six
  ];

  pythonImportsCheck = [ "eventlet" ];

  meta = {
    description = "Concurrent networking library for Python";
    homepage = "https://github.com/eventlet/eventlet/";
    license = lib.licenses.mit;
  };
})
