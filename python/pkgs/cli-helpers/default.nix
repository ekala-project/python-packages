{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
  configobj,
  tabulate,
  wcwidth,
}:

buildPythonPackage (finalAttrs: {
  pname = "cli-helpers";
  version = "3.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "cli_helpers";
    inherit (finalAttrs) version;
    hash = "sha256-6YGw1PeMylbbZ1cDe0Xu3pr6r0ALwgPvb8bhZ5eYnO4=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    configobj
    tabulate
    wcwidth # tabulate[widechars]
  ];

  pythonImportsCheck = [ "cli_helpers" ];

  meta = {
    description = "Python helpers for common CLI tasks";
    homepage = "https://cli-helpers.readthedocs.io/en/stable/";
    license = lib.licenses.bsd3;
  };
})
