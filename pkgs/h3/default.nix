{
  lib,
  stdenv,
  cmake,
  fetchFromGitHub,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "h3";
  version = "4.6.0";

  src = fetchFromGitHub {
    owner = "uber";
    repo = "h3";
    tag = "v${finalAttrs.version}";
    hash = "sha256-2Y4Gmt4maBIaHOtVLHVWNKzCdLJ/GzR42yRQlF7J448=";
  };

  outputs = [
    "out"
    "dev"
  ];

  nativeBuildInputs = [
    cmake
    cmake.configurePhaseHook
  ];

  cmakeFlags = [
    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
    (lib.cmakeBool "BUILD_BENCHMARKS" false)
    (lib.cmakeBool "BUILD_FUZZERS" false)
    (lib.cmakeBool "BUILD_GENERATORS" false)
    (lib.cmakeBool "ENABLE_COVERAGE" false)
    (lib.cmakeBool "ENABLE_FORMAT" false)
    (lib.cmakeBool "ENABLE_LINTING" false)
    (lib.cmakeBool "BUILD_FILTERS" false)
  ];

  meta = {
    homepage = "https://h3geo.org/";
    description = "Hexagonal hierarchical geospatial indexing system";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
  };
})
