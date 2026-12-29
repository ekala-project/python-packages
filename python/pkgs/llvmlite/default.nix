{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  isPyPy,

  setuptools,

  cmake,
  ninja,

  # llvmlite 0.50 supports exactly LLVM 22
  llvmPackages_22,
  libxml2,

  withStaticLLVM ? true,
}:

let
  llvm = llvmPackages_22.llvm;
in

buildPythonPackage (finalAttrs: {
  pname = "llvmlite";
  version = "0.50.0";
  pyproject = true;

  disabled = isPyPy;

  src = fetchFromGitHub {
    owner = "numba";
    repo = "llvmlite";
    tag = "v${finalAttrs.version}";
    hash = "sha256-JNnzfwMtQ2Hqdjs8QOr3KHFVulKCgkg0KHS9kDOvxSs=";
  };

  build-system = [ setuptools ];

  nativeBuildInputs = [
    cmake
    ninja
  ];

  buildInputs = [ llvm ] ++ lib.optionals withStaticLLVM [ libxml2.dev ];

  dontUseCmakeConfigure = true;

  env.LLVMLITE_SHARED = !withStaticLLVM;

  passthru = lib.optionalAttrs (!withStaticLLVM) { inherit llvm; };

  meta = {
    description = "Lightweight LLVM python binding for writing JIT compilers";
    downloadPage = "https://github.com/numba/llvmlite";
    homepage = "http://llvmlite.pydata.org/";
    license = lib.licenses.bsd2;
  };
})
