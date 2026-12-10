{
  lib,
  fetchPypi,
  # build-system
  setuptools,
  buildPythonPackage,
  pytest,
  numpy,
  cython,
}:

buildPythonPackage (finalAttrs: {
  pname = "imagecodecs-lite";
  version = "2019.12.3";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    sha256 = "0s4xb17qd7vimc46rafbjnibj4sf0lnv8cwl22k1h6zb7jhqmlcm";
  };

  # __builtins__ is a dict when setuptools exec()s setup.py; the numpy
  # setup flag it sets is obsolete anyway
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "__builtins__.__NUMPY_SETUP__ = False" ""
  '';

  build-system = [ setuptools ];

  nativeBuildInputs = [ cython ];

  nativeCheckInputs = [ pytest ];

  dependencies = [ numpy ];

  checkPhase = ''
    pytest
  '';

  # 2022.9.26 is a wheel-only, empty deprecation stub that just depends on
  # imagecodecs; stay on the last real release.
  passthru.skipBulkUpdate = true;

  meta = {
    description = "Block-oriented, in-memory buffer transformation, compression, and decompression functions";
    homepage = "https://www.lfd.uci.edu/~gohlke/";
    license = lib.licenses.bsd3;
  };
})
