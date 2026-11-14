{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aionanoleaf2";
  version = "1.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "loebi-ch";
    repo = "aionanoleaf2";
    tag = "v${finalAttrs.version}";
    hash = "sha256-JPNlUiSXmvIyNkBSCINNa1liphuJJygsrcXqdxSElRo=";
  };

  build-system = [ setuptools ];

  dependencies = [ aiohttp ];

  # upstream has no tests

  pythonImportsCheck = [ "aionanoleaf2" ];

  meta = {
    description = "Async Python package for the Nanoleaf API";
    homepage = "https://github.com/loebi-ch/aionanoleaf2";
    license = lib.licenses.lgpl3Plus;
  };
})
