{
  lib,
  buildPythonPackage,
  fetchPypi,
  cargo,
  rustPlatform,
  rustc,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydantic-core";
  version = "2.50.5";
  pyproject = true;

  src = fetchPypi {
    pname = "pydantic_core";
    inherit (finalAttrs) version;
    hash = "sha256-HnQIhgg/+VUw1pTmo/Ce2RS8+SpJbRas0wfGw0hPw20=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-D1oZbsjTEh6f4Quo9bBEz5WtB4L+zeQPxxqDkC8w5Vc=";
  };

  nativeBuildInputs = [
    cargo
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
    rustc
  ];

  dependencies = [ typing-extensions ];

  pythonImportsCheck = [ "pydantic_core" ];

  meta = {
    description = "Core validation logic for pydantic written in rust";
    homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
    license = lib.licenses.mit;
  };
})
