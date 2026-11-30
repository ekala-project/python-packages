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
  version = "2.15.5";
  pyproject = true;

  src = fetchPypi {
    pname = "cli_helpers";
    inherit (finalAttrs) version;
    hash = "sha256-9bHsbEm0TDWlgfdmCyDwn9TSMytfk09vWOPg/Wkd+PM=";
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
