{
  lib,
  authlib,
  buildPythonPackage,
  certifi,
  fetchFromGitHub,
  grpcio,
  httpx,
  packaging,
  protobuf,
  pydantic,
  pythonOlder,
  setuptools-scm,
  validators,
}:

buildPythonPackage (finalAttrs: {
  pname = "weaviate-client";
  version = "4.25.1";
  pyproject = true;

  disabled = pythonOlder "3.12";

  src = fetchFromGitHub {
    owner = "weaviate";
    repo = "weaviate-python-client";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Es8nr5irM+S8VMveVAIvRqm0JaMzVbFZzX06besqtxg=";
  };

  build-system = [ setuptools-scm ];

  dependencies = [
    authlib
    certifi
    grpcio
    httpx
    packaging
    protobuf
    pydantic
    validators
  ];

  pythonImportsCheck = [ "weaviate" ];

  meta = {
    description = "Python native client for easy interaction with a Weaviate instance";
    homepage = "https://github.com/weaviate/weaviate-python-client";
    license = lib.licenses.mit;
  };
})
