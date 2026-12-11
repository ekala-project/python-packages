{
  lib,
  buildPythonPackage,
  fetchpatch,
  fetchPypi,
  html5lib,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "mechanize";
  version = "0.4.11";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-VE0eXJegPyDnJlUf6oC1/kbbcgSRdGkj6JycaWDEt+g=";
  };

  build-system = [ setuptools ];

  dependencies = [ html5lib ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "mechanize" ];

  disabledTestPaths = [
    # Tests require network access
    "test/test_urllib2_localnet.py"
    "test/test_functional.py"
  ];

  disabledTests = [
    # Tests require network access
    "test_pickling"
    "test_password_manager"
  ];

  meta = {
    description = "Stateful programmatic web browsing in Python";
    homepage = "https://github.com/python-mechanize/mechanize";
    license = lib.licenses.bsd3;
  };
})
