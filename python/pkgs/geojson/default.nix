{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "geojson";
  version = "3.3.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-kug7nLN4pFC0LxIHu5sqAx+fyJGF8zUVPEQ2m4uLcf0=";
  };

  # setup.py hard-rejects interpreters newer than 3.14
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "10 <= minor_version <= 14" "10 <= minor_version"
  '';

  build-system = [ setuptools ];

  pythonImportsCheck = [ "geojson" ];

  meta = {
    homepage = "https://github.com/jazzband/geojson";
    description = "Python bindings and utilities for GeoJSON";
    license = lib.licenses.bsd3;
  };
})
