{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "bottle";
  version = "0.13.5";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-HBm95Peo7FHXl8wBaGwvQQ19nLppSwAKHpnR+s+dVI8=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "bottle" ];

  meta = {
    homepage = "https://bottlepy.org/";
    description = "Fast and simple micro-framework for small web-applications";
    mainProgram = "bottle.py";
    license = lib.licenses.mit;
  };
})
