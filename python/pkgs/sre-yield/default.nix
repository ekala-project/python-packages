{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "sre_yield";
  version = "1.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-6U8aKjy6//4dzRXB1U5AGhUX4FKqZMfTFk+I3HYde4o=";
  };

  # sre_constants and sre_parse were removed in Python 3.15
  postPatch = ''
    substituteInPlace sre_yield/__init__.py \
      --replace-fail "import sre_constants" "import re._constants as sre_constants" \
      --replace-fail "import sre_parse" "import re._parser as sre_parse"
  '';

  build-system = [ setuptools ];

  pythonImportsCheck = [ "sre_yield" ];

  meta = {
    description = "Python library to efficiently generate all values that can match a given regular expression";
    homepage = "https://github.com/sre-yield/sre-yield";
    license = lib.licenses.asl20;
  };
})
