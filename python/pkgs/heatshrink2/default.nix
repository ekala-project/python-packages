{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "heatshrink2";
  version = "0.15.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "eerimoq";
    repo = "pyheatshrink";
    tag = finalAttrs.version;
    fetchSubmodules = true;
    hash = "sha256-gP2DqFzGdlhQeG4QYHR+2ofVKlYISjLS9dnzg+u77tc=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "heatshrink2" ];

  meta = {
    description = "Compression using the Heatshrink algorithm";
    homepage = "https://github.com/eerimoq/pyheatshrink";
    license = lib.licenses.isc;
  };
})
