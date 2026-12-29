{
  lib,
  buildPythonPackage,
  rustPlatform,
  fetchFromGitHub,
  libiconv,
}:

buildPythonPackage (finalAttrs: {
  pname = "jiter";
  version = "0.21.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pydantic";
    repo = "jiter";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Lm3X43NLaPn6yCEUg9UDxCyNyNUdpGVZipiHIKcHDPs=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-bGQXQRkeTbf/RMbXNoqOp0IL/iLAah/CPHiOwXjA8QM=";
  };

  buildAndTestSubdir = "crates/jiter-python";

  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];

  build-system = [ rustPlatform.maturinBuildHook ];

  buildInputs = [ libiconv ];

  pythonImportsCheck = [ "jiter" ];

  meta = {
    description = "Fast iterable JSON parser";
    homepage = "https://github.com/pydantic/jiter/";
    license = lib.licenses.mit;
  };
})
