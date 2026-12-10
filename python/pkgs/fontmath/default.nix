{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  fonttools,
  setuptools-scm,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "fontmath";
  version = "0.11.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-XYv8Dm6Jj78QPxtsiW3QkO30LeQBOO5B/rX63f2/NNU=";
  };

  build-system = [ setuptools ];

  nativeBuildInputs = [ setuptools-scm ];

  dependencies = [ fonttools ];

  nativeCheckInputs = [ pytestCheckHook ];

  meta = {
    description = "Collection of objects that implement fast font, glyph, etc. math";
    homepage = "https://github.com/robotools/fontMath/";
    license = lib.licenses.mit;
  };
})
