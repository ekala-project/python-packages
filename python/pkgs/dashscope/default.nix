{
  # Basic
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # Build system
  setuptools,
  # Dependencies
  aiohttp,
  certifi,
  cryptography,
  fastapi,
  httpx,
  httpx-sse,
  opentelemetry-sdk,
  pydantic,
  pyyaml,
  requests,
  rich,
  tenacity,
  tiktoken,
  typer,
  typing-extensions,
  uvicorn,
  websocket-client,
}:

buildPythonPackage (finalAttrs: {
  pname = "dashscope";
  version = "2.1.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "dashscope";
    repo = "dashscope-sdk-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-NPIIBEzdUbrYDpDjJr4KKKYd7BpU0Muwo+Y+2TMMT0U=";
  };

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    certifi
    cryptography
    fastapi
    httpx
    httpx-sse
    opentelemetry-sdk
    pydantic
    pyyaml
    requests
    rich
    tenacity
    tiktoken
    typer
    typing-extensions
    uvicorn
    websocket-client
  ];

  # Specify the version explicitly
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "version=get_version()," "version='${finalAttrs.version}',"
  '';
  pythonImportsCheck = [ "dashscope" ];
  meta = {
    description = "Python SDK for dashscope";
    homepage = "https://github.com/dashscope/dashscope-sdk-python";
    license = lib.licenses.asl20;
  };
})
