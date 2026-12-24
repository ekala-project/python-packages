{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  libiconv,
  numpy,
  rustPlatform,
  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "blake3";
  version = "1.0.12";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "oconnor663";
    repo = "blake3-py";
    tag = finalAttrs.version;
    hash = "sha256-83sYVnVZmM5YckoNkdL3iF9cke16DwWrnNEARGxQvKg=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-qAueJovcDJgIkwY/gG/JnNjWoD4he1tBheHDM3XAI6M=";
  };

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
    libiconv
  ];

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];
  pythonImportsCheck = [ "blake3" ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Python bindings for the BLAKE3 cryptographic hash function";
    homepage = "https://github.com/oconnor663/blake3-py";
    license = with lib.licenses; [
      cc0
      asl20
    ];
  };
})
