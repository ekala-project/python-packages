{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,
  setuptools,
  probatio,
}:

buildPythonPackage (finalAttrs: {
  pname = "hatasmota";
  version = "0.11.0";
  pyproject = true;

  disabled = pythonOlder "3.13";

  src = fetchFromGitHub {
    owner = "emontnemery";
    repo = "hatasmota";
    tag = finalAttrs.version;
    hash = "sha256-IEwyRGpokP5JCPgc04dyCf143GmDCH7yDro3oLPPodI=";
  };

  build-system = [ setuptools ];

  pythonRelaxDeps = [ "aiohttp" ];

  dependencies = [
    aiohttp
    probatio
  ];

  # Project has no tests

  pythonImportsCheck = [ "hatasmota" ];

  meta = {
    description = "Python module to help parse and construct Tasmota MQTT messages";
    homepage = "https://github.com/emontnemery/hatasmota";
    license = lib.licenses.mit;
  };
})
