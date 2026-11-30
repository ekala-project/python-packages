{
  lib,
  buildPythonPackage,
  fetchPypi,
  pbr,
  six,
  setuptools,
  wrapt,
}:

buildPythonPackage (finalAttrs: {
  pname = "debtcollector";
  version = "3.2.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-jpDDURkAnDXpTwxbEB9h0euRxhRlXOTdW5xvULuPCQ8=";
  };

  build-system = [
    pbr
    setuptools
  ];

  dependencies = [
    six
    wrapt
  ];

  pythonImportsCheck = [ "debtcollector" ];

  meta = {
    description = "Collection of Python deprecation patterns and strategies that help you collect your technical debt in a non-destructive manner";
    homepage = "https://github.com/openstack/debtcollector";
    license = lib.licenses.asl20;
  };
})
