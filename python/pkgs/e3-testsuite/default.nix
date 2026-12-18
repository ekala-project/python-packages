{
  lib,
  buildPythonPackage,
  e3-core,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "e3-testsuite";
  version = "27.3";
  pyproject = true;

  src = fetchPypi {
    pname = "e3_testsuite";
    inherit (finalAttrs) version;
    hash = "sha256-v01lmX/i3E64t6NNyv4duFIQYoRzNl7iqhoBPXdp044=";
  };

  build-system = [ setuptools ];

  dependencies = [ e3-core ];

  pythonImportsCheck = [ "e3" ];

  meta = {
    description = "Generic testsuite framework in Python";
    homepage = "https://github.com/AdaCore/e3-testsuite/";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
})
