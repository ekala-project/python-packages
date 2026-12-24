{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  aiohttp,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiomusiccast";
  version = "0.16.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "vigonotion";
    repo = "aiomusiccast";
    tag = finalAttrs.version;
    hash = "sha256-ex6aYtw0+hribuAymS+GDBrwgeSH6UuH2K3Ll9WnG2s=";
  };

  postPatch = ''
    substituteInPlace aiomusiccast/__init__.py \
      --replace-fail '__version__ = "0.0.0"' '__version__ = "${finalAttrs.version}"'
  '';

  build-system = [ hatchling ];

  dependencies = [
    aiohttp
  ];

  # upstream has no tests

  pythonImportsCheck = [ "aiomusiccast" ];

  meta = {
    description = "Companion library for musiccast devices intended for the Home Assistant integration";
    homepage = "https://github.com/vigonotion/aiomusiccast";
    license = lib.licenses.mit;
  };
})
