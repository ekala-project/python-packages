{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "jsonpointer";
  version = "3.12";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-ej3MEbZAU+qpxUnoXkE/jUCgdSFfeTozG+2RgqFCUa4=";
  };

  build-system = [ setuptools ];

  meta = {
    description = "Resolve JSON Pointers in Python";
    mainProgram = "jsonpointer";
    homepage = "https://github.com/stefankoegl/python-json-pointer";
    license = lib.licenses.bsd2;
  };
})
