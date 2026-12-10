{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "loro";
  version = "1.19.0";
  pyproject = true;

  # PyPI no longer publishes an sdist
  src = fetchFromGitHub {
    owner = "loro-dev";
    repo = "loro-py";
    tag = "v${finalAttrs.version}";
    hash = "sha256-a2/dBJl59fgB7v6B1OUs6YTFl0Sk4JeN8Bt/iNvE+9k=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-lcfD2663KrddHb7mxodY4VHfEAbfdbyxyXWRHnY3/gs=";
  };

  build-system = [
    rustPlatform.maturinBuildHook
    rustPlatform.cargoSetupHook
  ];

  pythonImportsCheck = [ "loro" ];

  meta = {
    description = "Data collaborative and version-controlled JSON with CRDTs";
    homepage = "https://github.com/loro-dev/loro-py";
    license = lib.licenses.mit;
  };
})
