{
  lib,
  buildPythonPackage,
  buildPackages,
  fetchFromGitHub,
  httpx,
  msgspec,
  orjson,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "pinecone";
  version = "10.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pinecone-io";
    repo = "pinecone-python-client";
    tag = "v${finalAttrs.version}";
    hash = "sha256-P/lDCfXCmLqQUxkWbH75zKq5XdocLvGIqjiE4dXCpQg=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-ZCalE4tarPxQ5PpmyK4cQJ6Fet6ljR5m7ha7oaUZZHs=";
  };

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  env.PROTOC = "${lib.getExe buildPackages.protobuf}";

  dependencies = [
    httpx
    msgspec
    orjson
  ];

  pythonImportsCheck = [ "pinecone" ];

  meta = {
    description = "Pinecone Python SDK";
    homepage = "https://www.pinecone.io/";
    license = lib.licenses.asl20;
  };
})
