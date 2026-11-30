{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "airthings-cloud";
  version = "0.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Danielhiversen";
    repo = "pyAirthings";
    tag = finalAttrs.version;
    hash = "sha256-LVYzPAo84ZW1bdkKZ0Es6Rzb+yC1Ui6AIbkcdfuIMlo=";
  };

  build-system = [ setuptools ];

  dependencies = [ aiohttp ];

  # Project has no tests

  pythonImportsCheck = [ "airthings" ];

  meta = {
    description = "Python module for Airthings";
    homepage = "https://github.com/Danielhiversen/pyAirthings";
    license = lib.licenses.mit;
  };
})
