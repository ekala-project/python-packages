{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "bracex";
  version = "3.2.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-weZ+tZ+BRF3uFbLFiLfIE1K2l8+9bEkxopQ+prceteo=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "bracex" ];

  meta = {
    homepage = "https://github.com/facelessuser/bracex";
    description = "Bash style brace expansion for Python";
    license = lib.licenses.mit;
  };
})
