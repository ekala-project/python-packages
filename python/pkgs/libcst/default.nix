{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  cargo,
  libiconv,
  pyyaml,
  rustPlatform,
  rustc,
  setuptools-rust,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "libcst";
  version = "1.10.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Instagram";
    repo = "LibCST";
    tag = "v${finalAttrs.version}";
    hash = "sha256-g88/bZ6B1KlbKh8BskUKVSzrOM6d+j8GVk/8oxIEuAk=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs)
      pname
      version
      src
      cargoRoot
      ;
    hash = "sha256-t2PEENk93oDr6pLDerePm1tbpn0TKvxWC3ssQZlnl/0=";
  };

  cargoRoot = "native";

  build-system = [
    setuptools-rust
    setuptools-scm
  ];

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
    cargo
    rustc
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];

  # upstream requires pyyaml>=6.0.4 on python>=3.15
  pythonRelaxDeps = [ "pyyaml" ];

  dependencies = [
    pyyaml
  ];

  pythonImportsCheck = [ "libcst" ];

  meta = {
    description = "Concrete Syntax Tree (CST) parser and serializer library for Python";
    homepage = "https://github.com/Instagram/LibCST";
    license = with lib.licenses; [
      mit
      asl20
      psfl
    ];
  };
})
