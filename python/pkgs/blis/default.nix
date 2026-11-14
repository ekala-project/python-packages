{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,
  cython,
  numpy,

  # tests

  # passthru
  blis,
  numpy_1,
  gitUpdater,
}:

buildPythonPackage (finalAttrs: {
  pname = "blis";
  version = "1.3.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "explosion";
    repo = "cython-blis";
    tag = "release-v${finalAttrs.version}";
    hash = "sha256-t0ZSixoo/4I6DIRcYg+h1qPsqIbgSN1paM9JOIOTZ8U=";
  };

  build-system = [
    setuptools
    cython
    numpy
  ];

  env =
    # Fallback to generic architectures when necessary:
    # https://github.com/explosion/cython-blis?tab=readme-ov-file#building-blis-for-alternative-architectures
    lib.optionalAttrs
      (
        # error: [Errno 2] No such file or directory: '/build/source/blis/_src/make/linux-cortexa57.jsonl'
        (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)

        # cc1: error: bad value ‘knl’ for ‘-march=’ switch
        # https://gcc.gnu.org/gcc-15/changes.html#x86
        || (
          stdenv.hostPlatform.isLinux
          && stdenv.hostPlatform.isx86_64
          && stdenv.cc.isGNU
          && lib.versionAtLeast stdenv.cc.version "15"
        )
      )
      {
        BLIS_ARCH = "generic";
      };

  dependencies = [ numpy ];

  pythonImportsCheck = [ "blis" ];
  # remove src module, so tests use the installed module instead
  passthru = {
    tests = {
      numpy_1 = blis.overridePythonAttrs (old: {
        numpy = numpy_1;
      });
    };
    updateScript = gitUpdater {
      rev-prefix = "release-v";
    };
  };

  meta = {
    description = "BLAS-like linear algebra library";
    homepage = "https://github.com/explosion/cython-blis";
    license = lib.licenses.bsd3;
  };
})
