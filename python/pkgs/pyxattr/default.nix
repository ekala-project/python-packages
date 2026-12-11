{
  lib,
  attr,
  fetchPypi,
  stdenv,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyxattr";
  version = "0.9.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-nkWfkSaLyX2qbM1J8/ls/RGJ5S0HLMpmy2hca989dRY=";
  };

  build-system = [ setuptools ];

  # IOError: [Errno 95] Operation not supported (expected)

  buildInputs = lib.optional (lib.meta.availableOn stdenv.buildPlatform attr) attr;

  meta = {
    description = "Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
    license = lib.licenses.lgpl21Plus;
    # Darwin doesn't need `attr` for this.
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
