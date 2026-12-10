{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  configobj,
  tabulate,
}:

buildPythonPackage (finalAttrs: {
  pname = "cli-helpers";
  version = "2.15.7";
  pyproject = true;

  src = fetchPypi {
    pname = "cli_helpers";
    inherit (finalAttrs) version;
    hash = "sha256-vYbvZSs3DFuZT1wDf3u2nZbxEVzbTpUekpDWe4sgP/c=";
  };

  build-system = [ setuptools ];

  dependencies = [
    configobj
    tabulate
  ];

  pythonImportsCheck = [ "cli_helpers" ];

  meta = {
    description = "Python helpers for common CLI tasks";
    homepage = "https://cli-helpers.readthedocs.io/en/stable/";
    license = lib.licenses.bsd3;
  };
})
