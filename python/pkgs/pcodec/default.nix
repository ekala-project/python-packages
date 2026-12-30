{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,

  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "pcodec";
  version = "1.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pcodec";
    repo = "pcodec";
    tag = "v${finalAttrs.version}";
    hash = "sha256-gxwI7hoiT1Loujr9H1nPrK3QE30BUj/KbFPDTgfR8hk=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-PBk/L7Gw3nhGjAG66iBo6EY/MKZgjsMeUq7mFtKMAmE=";
  };

  buildAndTestSubdir = "pco_python";

  dependencies = [ numpy ];

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
  ];

  pythonImportsCheck = [ "pcodec" ];

  meta = {
    description = "Lossless codec for numerical data";
    homepage = "https://github.com/pcodec/pcodec";
    license = lib.licenses.asl20;
  };
})
