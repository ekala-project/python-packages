{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "asyncsleepiq";
  version = "1.9.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-rVe9DaJRddmcOVjhCdq0ugPerDiroxDyveCXB5lLnww=";
  };

  nativeBuildInputs = [ setuptools ];

  dependencies = [ aiohttp ];

  # upstream has no tests

  pythonImportsCheck = [ "asyncsleepiq" ];

  meta = {
    description = "Async interface to SleepIQ API";
    homepage = "https://github.com/kbickar/asyncsleepiq";
    license = lib.licenses.mit;
  };
})
