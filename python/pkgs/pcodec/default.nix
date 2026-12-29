{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,

  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "pcodec";
  version = "1.0.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pcodec";
    repo = "pcodec";
    tag = "v${finalAttrs.version}";
    hash = "sha256-fL+UCaQ8GdIe7e4Y7VeaWkjoNwuXXqaW2fHkaWs+1Lw=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-4RRN4gyEQdnpiljxa1kPM2/naarpFrKMoTVLpXD3f4A=";
  };

  buildAndTestSubdir = "pco_python";

  dependencies = [ numpy ];

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
  ];
  # PyO3 in this release does not yet support Python 3.15
  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;

  pythonImportsCheck = [ "pcodec" ];

  meta = {
    description = "Lossless codec for numerical data";
    homepage = "https://github.com/pcodec/pcodec";
    license = lib.licenses.asl20;
  };
})
