{
  lib,
  aiohttp,
  aioresponses,
  anyio,
  buildPythonPackage,
  fetchFromGitHub,
  orjson,
  pint,
  pytestCheckHook,
  setuptools,
  writableTmpDirAsHomeHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiocomelit";
  version = "3.0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "chemelli74";
    repo = "aiocomelit";
    tag = "v${finalAttrs.version}";
    hash = "sha256-6opsgbIBe7KbZ6GBXcpchYzpN4vwuaFPBraYMdnTHxU=";
  };

  # meteorjson (an orjson fork) is not packaged; it is API-compatible with orjson
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools>=84.2.1", "wheel"' '"setuptools"' \
      --replace-fail '"aiohttp (>=3.14.5)"' '"aiohttp"' \
      --replace-fail '"meteorjson (>=3.13.0,<4)"' '"orjson"'
    substituteInPlace src/aiocomelit/api.py tests/conftest.py tests/test_common_api.py \
      --replace-fail meteorjson orjson
  '';

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    orjson
    pint
  ];

  nativeCheckInputs = [
    aioresponses
    anyio
    pytestCheckHook
    writableTmpDirAsHomeHook
  ];

  pythonImportsCheck = [ "aiocomelit" ];

  meta = {
    description = "Library to control Comelit Simplehome";
    homepage = "https://github.com/chemelli74/aiocomelit";
    license = lib.licenses.asl20;
  };
})
