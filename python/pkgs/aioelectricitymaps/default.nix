{
  lib,
  aiohttp,
  aioresponses,
  buildPythonPackage,
  fetchFromGitHub,
  mashumaro,
  orjson,
  pytest-asyncio,
  pytest-cov-stub,
  pytestCheckHook,
  syrupy,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "aioelectricitymaps";
  version = "1.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jpbede";
    repo = "aioelectricitymaps";
    tag = "v${finalAttrs.version}";
    hash = "sha256-9N99xmCFh9/4PGPeKhbk5zmkHKoRVJSKfSJHcFPcGn8=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"' \
      --replace-fail '"uv_build>=0.13.12,<0.14"' '"uv_build"'
  '';

  build-system = [ uv-build ];

  dependencies = [
    aiohttp
    mashumaro
    orjson
  ];

  nativeCheckInputs = [
    aioresponses
    pytest-asyncio
    pytest-cov-stub
    pytestCheckHook
    syrupy
  ];

  pythonImportsCheck = [ "aioelectricitymaps" ];

  # https://github.com/jpbede/aioelectricitymaps/pull/415
  pytestFlags = [ "--snapshot-update" ];

  meta = {
    description = "Module for interacting with Electricity maps";
    homepage = "https://github.com/jpbede/aioelectricitymaps";
    license = lib.licenses.mit;
  };
})
