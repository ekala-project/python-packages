{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  aiohttp,
  pytest-asyncio,
  pytestCheckHook,
  urllib3,
  xmltodict,
}:

buildPythonPackage (finalAttrs: {
  pname = "asusrouter";
  version = "2.0.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Vaskivskyi";
    repo = "asusrouter";
    tag = finalAttrs.version;
    hash = "sha256-uCpbBt65NO/MWMbCqLBiuw6YuBImSs6cnbcf2gUGRGs=";
  };

  postPatch = ''
    sed -i 's/"setuptools==[^"]*"/"setuptools"/' pyproject.toml
  '';

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    urllib3
    xmltodict
  ];

  nativeCheckInputs = [
    pytest-asyncio
    pytestCheckHook
  ];

  pythonImportsCheck = [ "asusrouter" ];

  meta = {
    description = "API wrapper for communication with ASUSWRT-powered routers using HTTP protocol";
    homepage = "https://github.com/Vaskivskyi/asusrouter";
    license = lib.licenses.asl20;
  };
})
