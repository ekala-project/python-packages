{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  stdenv,
  cython,
  extension-helpers,
  setuptools,
  setuptools-scm,
  astropy-iers-data,
  numpy,
  packaging,
  pyerfa,
  pyyaml,
}:

buildPythonPackage (finalAttrs: {
  pname = "astropy";
  version = "8.0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "astropy";
    repo = "astropy";
    tag = "v${finalAttrs.version}";
    hash = "sha256-OHjzXb6Mv/4yCutHFJ+pSDE7JpZT1e4TW1a/AvcDRks=";
  };

  env = lib.optionalAttrs stdenv.cc.isClang {
    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
  };

  build-system = [
    cython
    extension-helpers
    setuptools
    setuptools-scm
  ];

  # The minimum astropy-iers-data version is bumped on every release, even
  # though older data still works at runtime
  pythonRelaxDeps = [ "astropy-iers-data" ];

  dependencies = [
    astropy-iers-data
    numpy
    packaging
    pyerfa
    pyyaml
  ];

  pythonImportsCheck = [ "astropy" ];

  meta = {
    description = "Astronomy/Astrophysics library for Python";
    homepage = "https://www.astropy.org";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.all;
  };
})
