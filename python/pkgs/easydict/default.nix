{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "easydict";
  version = "1.15";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-TxPmbby5X77w8J2wSsfvMCNIQ/lpP0VqYLWza3/s8wc=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonImportsCheck = [ "easydict" ];

  meta = {
    description = "Access dict values as attributes (works recursively)";
    homepage = "https://github.com/makinacorpus/easydict";
    license = lib.licenses.lgpl3;
  };
})
