{
  lib,
  buildPythonPackage,
  fetchPypi,
  aiohttp,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "fastdotcom";
  version = "0.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "fastdotcom";
    inherit (finalAttrs) version;
    hash = "sha256-jcm1e+iMINc+6YpoNtFZY0LXH3n8ZlyXwEathyYziMc=";
  };

  build-system = [ hatchling ];

  dependencies = [ aiohttp ];

  # Project has no tests
  pythonImportsCheck = [ "fastdotcom" ];

  meta = {
    description = "Async Python API and CLI for testing internet speed on Fast.com";
    homepage = "https://github.com/nkgilley/fast.com";
    license = lib.licenses.mit;
  };
})
