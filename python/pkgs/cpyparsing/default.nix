{
  lib,
  buildPythonPackage,
  fetchPypi,
  cython,
  pexpect,
  python,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "cpyparsing";
  version = "2.4.7.2.4.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-NymuetfjYzg1NjjNlHWAslAQ92RsqLjo1fXFZXceSsc=";
  };

  nativeBuildInputs = [
    cython
    setuptools
  ];

  nativeCheckInputs = [ pexpect ];

  checkPhase = ''
    ${python.interpreter} tests/cPyparsing_test.py
  '';

  pythonImportsCheck = [ "cPyparsing" ];

  meta = {
    description = "Cython PyParsing implementation";
    homepage = "https://github.com/evhub/cpyparsing";
    license = lib.licenses.asl20;
  };
})
