{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aenum";
  version = "3.1.18";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-4C4S6mYGtf8Kkqhykz9MIunA9RpDxDbpeuDso+5RwsU=";
  };

  nativeBuildInputs = [ setuptools ];

  pythonImportsCheck = [ "aenum" ];

  meta = {
    description = "Advanced Enumerations (compatible with Python's stdlib Enum), NamedTuples, and NamedConstants";
    homepage = "https://github.com/ethanfurman/aenum";
    license = lib.licenses.bsd3;
  };
})
