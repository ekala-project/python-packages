{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "caio";
  version = "1.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mosquito";
    repo = "caio";
    tag = finalAttrs.version;
    hash = "sha256-6A34x6Gc8UXl2txwjcx9vjznK4bpdhp0+22eUMXw/gw=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-TPV+uqfZmhOsGrkshsjRbmqlbYUg6v1oKEimdJ57HdA=";
  };

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  pythonImportsCheck = [
    "caio"
    "caio.abstract"
  ];

  meta = {
    description = "Python Async file IO library";
    homepage = "https://github.com/mosquito/caio";
    license = lib.licenses.asl20;
  };
})
