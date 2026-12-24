{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  aiohttp,
  orjson,
  yarl,
  aioresponses,
  pytest-asyncio,
  pytest-cov-stub,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiosolaredge";
  version = "1.1.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "bdraco";
    repo = "aiosolaredge";
    tag = "v${finalAttrs.version}";
    hash = "sha256-/I9zTLBfP3mfttFY1mVEHZKTXD/d2UnIYbJEfqzbfIM=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    aiohttp
    orjson
    yarl
  ];

  pythonImportsCheck = [ "aiosolaredge" ];

  nativeCheckInputs = [
    aioresponses
    pytest-asyncio
    pytest-cov-stub
    pytestCheckHook
  ];

  meta = {
    description = "Asyncio SolarEdge API client";
    homepage = "https://github.com/bdraco/aiosolaredge";
    license = lib.licenses.mit;
  };
})
