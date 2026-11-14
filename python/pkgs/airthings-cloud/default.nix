{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "airthings-cloud";
  version = "0.3.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Danielhiversen";
    repo = "pyAirthings";
    tag = finalAttrs.version;
    hash = "sha256-HOhzMKYrKk3OvcfGc9/1Jrend/sjW0ZOmgNVr57jr7k=";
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
