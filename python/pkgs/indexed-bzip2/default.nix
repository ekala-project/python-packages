{
  lib,
  buildPythonPackage,
  cython,
  fetchPypi,
  setuptools,
  wheel,
}:

buildPythonPackage (finalAttrs: {
  pname = "indexed_bzip2";
  version = "2.0.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-25aYAD2K92DM+31HCNQ1gszMC/wibOghjxzR3nUlyoY=";
  };

  # Upstream pins setuptools < 81 and cython ~= 3.0 for issues not affecting us
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools >= 61.2, < 81"' '"setuptools >= 61.2"' \
      --replace-fail '"cython ~= 3.0"' '"cython >= 3.0"'
  '';

  build-system = [
    cython
    setuptools
    wheel
  ];

  # has no tests

  pythonImportsCheck = [ "indexed_bzip2" ];

  meta = {
    description = "Python library for parallel decompression and seeking within compressed bzip2 files";
    mainProgram = "ibzip2";
    homepage = "https://github.com/mxmlnkn/indexed_bzip2";
    license = lib.licenses.mit; # dual MIT and asl20, https://internals.rust-lang.org/t/rationale-of-apache-dual-licensing/8952
  };
})
