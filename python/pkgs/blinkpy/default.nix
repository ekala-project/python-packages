{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  aiofiles,
  aiohttp,
  pytest-asyncio,
  pytestCheckHook,
  python-dateutil,
  python-slugify,
  requests,
  setuptools,
  sortedcontainers,
}:

buildPythonPackage (finalAttrs: {
  pname = "blinkpy";
  version = "0.26.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fronzbot";
    repo = "blinkpy";
    tag = "v${finalAttrs.version}";
    hash = "sha256-zieqZ5/hZprKckTObqVHTFHQUWZEUqKRpCsy93bljv4=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "wheel>=0.40,<0.49" wheel \
      --replace-fail "setuptools>=68,<85" setuptools
  '';

  build-system = [ setuptools ];

  pythonRelaxDeps = [
    "aiohttp"
    "requests"
  ];

  dependencies = [
    aiofiles
    aiohttp
    python-dateutil
    python-slugify
    requests
    sortedcontainers
  ];

  nativeCheckInputs = [
    pytest-asyncio
    pytestCheckHook
  ];

  pythonImportsCheck = [
    "blinkpy"
    "blinkpy.api"
    "blinkpy.auth"
    "blinkpy.blinkpy"
    "blinkpy.camera"
    "blinkpy.helpers.util"
    "blinkpy.sync_module"
  ];

  meta = {
    description = "Python library for the Blink Camera system";
    homepage = "https://github.com/fronzbot/blinkpy";
    license = lib.licenses.mit;
  };
})
