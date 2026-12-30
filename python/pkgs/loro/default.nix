{
  lib,
  buildPythonPackage,
  fetchPypi,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "loro";
  version = "1.21.3";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-B6YZbgOKHbt8nXKkKp+mgwdt4/YKLRybEtBnJJKjMCw=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-qae+4NoyGbsCft3nwdlxYhUBPhynuuOHjKwXE1I455I=";
  };

  build-system = [
    rustPlatform.maturinBuildHook
    rustPlatform.cargoSetupHook
  ];

  meta = {
    description = "Data collaborative and version-controlled JSON with CRDTs";
    homepage = "https://github.com/loro-dev/loro-py";
    license = lib.licenses.mit;
  };
})
