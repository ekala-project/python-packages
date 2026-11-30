{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  # corepkgs rustPlatform.fetchCargoVendor bootstraps requests with
  # `charset-normalizer.override { withMypyc = false; }`. This package does
  # not mypyc-compile; accept the argument so that override does not fail.
  withMypyc ? false,
}:

buildPythonPackage (finalAttrs: {
  pname = "charset-normalizer";
  version = "3.5.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jawah";
    repo = "charset_normalizer";
    tag = finalAttrs.version;
    hash = "sha256-yRz/j6uAazRuVDIEE9PXCM/Nar4kSuGl2DR0OB313e0=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "charset_normalizer" ];

  meta = {
    description = "Python module for encoding and language detection";
    mainProgram = "normalizer";
    homepage = "https://charset-normalizer.readthedocs.io/";
    license = lib.licenses.mit;
  };
})
