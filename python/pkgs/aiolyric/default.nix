{
  lib,
  aiohttp,
  aioresponses,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-asyncio,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiolyric";
  version = "2.5.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "timmo001";
    repo = "aiolyric";
    tag = finalAttrs.version;
    hash = "sha256-DRo6B3N85LFMON/lsizNaFynfGc0IpMCp1KeaW1fvQ8=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
    # upstream pins an exact setuptools version that renovate bumps frequently
    sed -i 's/"setuptools==[^"]*"/"setuptools"/' pyproject.toml
  '';

  build-system = [
    setuptools
  ];

  pythonRelaxDeps = [
    # requires aiohttp>=3.14.4
    "aiohttp"
  ];

  dependencies = [
    aiohttp
  ];

  nativeCheckInputs = [
    aioresponses
    pytest-asyncio
    pytestCheckHook
  ];

  pythonImportsCheck = [ "aiolyric" ];

  meta = {
    description = "Python module for the Honeywell Lyric Platform";
    homepage = "https://github.com/timmo001/aiolyric";
    license = lib.licenses.asl20;
  };
})
