{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "bitvavo-aio";
  version = "1.0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cyberjunky";
    repo = "bitvavo-aio";
    tag = finalAttrs.version;
    hash = "sha256-N6yiIukvQNyRTg9RJG3hVSqzIpY6jsnwmzwbCwCbWjU=";
  };

  build-system = [ setuptools ];

  dependencies = [ aiohttp ];

  # Project has no tests

  pythonImportsCheck = [ "bitvavo" ];

  meta = {
    description = "Python client for Bitvavo crypto exchange API";
    homepage = "https://github.com/cyberjunky/bitvavo-aio";
    license = lib.licenses.asl20;
  };
})
