{
  lib,
  fetchFromGitHub,
  stdenv,
  cmake,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "dlpack";
  version = "1.4";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "dmlc";
    repo = "dlpack";
    tag = "v${finalAttrs.version}";
    hash = "sha256-CCFSmJTuDduzZo7NgOvo7bqqzfyPm+sGY8TG8z2GE5c=";
  };

  nativeBuildInputs = [
    cmake
    cmake.configurePhaseHook
  ];

  # no tests
  doCheck = false;

  meta = {
    description = "Open in-memory tensor structure for sharing tensors among frameworks";
    homepage = "https://github.com/dmlc/dlpack";
    downloadPage = "https://github.com/dmlc/dlpack/releases";
    license = lib.licenses.asl20;
  };
})
