{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  poetry-core,

  # dependencies
  fastavro,
  httpx,
  pydantic,
  pydantic-core,
  requests,
  tokenizers,
  types-requests,
  typing-extensions,

  # optional-dependencies
  aiohttp,
  httpx-aiohttp,
  oci,
}:

buildPythonPackage (finalAttrs: {
  pname = "cohere";
  version = "7.07";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cohere-ai";
    repo = "cohere-python";
    tag = finalAttrs.version;
    hash = "sha256-VirCeOI8m/+W6cG8J2DCO7qzrlW49h+KI1qn4mh4LaA=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    fastavro
    httpx
    pydantic
    pydantic-core
    requests
    tokenizers
    types-requests
    typing-extensions
  ];

  pythonRelaxDeps = [
    "pydantic-core"
  ];

  optional-dependencies = {
    aiohttp = [
      aiohttp
      httpx-aiohttp
    ];
    oci = [ oci ];
  };

  # tests require CO_API_KEY

  pythonImportsCheck = [ "cohere" ];

  meta = {
    description = "Simplify interfacing with the Cohere API";
    homepage = "https://docs.cohere.com/docs";
    license = lib.licenses.mit;
  };
})
