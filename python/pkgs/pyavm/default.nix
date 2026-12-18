{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyavm";
  version = "0.9.10";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-f2B+wtDOcyBNFO7lxUX0INT1t6w/WSenrdeBcvmQbcE=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonImportsCheck = [ "pyavm" ];

  meta = {
    description = "Simple pure-python AVM meta-data handling";
    homepage = "https://astrofrog.github.io/pyavm/";
    license = lib.licenses.mit;
  };
})
