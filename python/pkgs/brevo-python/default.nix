{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  aiohttp,
  httpx,
  httpx-aiohttp,
  pydantic,
  pydantic-core,
  typing-extensions,
  pytestCheckHook,
  pytest-asyncio,
}:

buildPythonPackage (finalAttrs: {
  pname = "brevo-python";
  version = "5.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "getbrevo";
    repo = "brevo-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-WYcqX+aip0NCSlBay76vvwi/ZkYuhxo3s0c2FFj507U=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    httpx
    pydantic
    pydantic-core
    typing-extensions
  ];

  optional-dependencies = {
    aiohttp = [
      aiohttp
      httpx-aiohttp
    ];
  };

  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
  ];

  pythonImportsCheck = [ "brevo" ];

  meta = {
    description = "Fully-featured Python API client to interact with Brevo";
    homepage = "https://github.com/getbrevo/brevo-python";
    changelog = "https://github.com/getbrevo/brevo-python/blob/${finalAttrs.src.tag}/changelog.md";
    license = lib.licenses.mit;
  };
})
