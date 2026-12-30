{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "jellyfish";
  version = "1.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jamesturk";
    repo = "jellyfish";
    tag = "v${finalAttrs.version}";
    hash = "sha256-6pT6tYuLcGSwU4pfpg0sxMU2Gt829AFy4GYmvuSC2wk=";
  };

  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
  };

  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';

  build-system = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  pythonImportsCheck = [ "jellyfish" ];

  meta = {
    description = "Python library for doing approximate and phonetic matching of strings";
    homepage = "https://github.com/jamesturk/jellyfish";
    license = lib.licenses.mit;
  };
})
