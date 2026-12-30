{
  lib,
  buildPythonPackage,
  click,
  fetchPypi,
  hatchling,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "kml2geojson";
  version = "6.0.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-E0BEjGTwns9kbNfdq4yB8ny6eLIRjC63R06tCVu97fc=";
  };

  build-system = [ hatchling ];

  dependencies = [ click ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "kml2geojson" ];

  meta = {
    description = "Library to convert KML to GeoJSON";
    homepage = "https://codeberg.org/araichev/kml2geojson";
    license = lib.licenses.mit;
    mainProgram = "k2g";
  };
})
