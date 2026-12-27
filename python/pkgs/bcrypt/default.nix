{
  lib,
  buildPythonPackage,
  cargo,
  rustPlatform,
  rustc,
  setuptools,
  setuptools-rust,
  fetchFromGitHub,
}:

buildPythonPackage (finalAttrs: {
  pname = "bcrypt";
  version = "5.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pyca";
    repo = "bcrypt";
    tag = finalAttrs.version;
    hash = "sha256-wGZb9lIB7hMHgBrEnMzTo9wjPejLtyVC1a5jfJp7+oE=";
  };

  cargoRoot = "src/_bcrypt";
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs)
      pname
      version
      src
      cargoRoot
      ;
    hash = "sha256-zrGNp2Eyt1rP0D67omhgN4G59UcTDVxIxUbPsCZWFUE=";
  };

  build-system = [
    setuptools
    setuptools-rust
  ];

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
    cargo
    rustc
  ];
  pythonImportsCheck = [ "bcrypt" ];
  meta = {
    description = "Modern password hashing for your software and your servers";
    homepage = "https://github.com/pyca/bcrypt/";
    license = lib.licenses.asl20;
  };
})
