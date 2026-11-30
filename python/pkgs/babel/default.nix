{
  lib,
  buildPythonPackage,
  fetchPypi,
  isPyPy,

  # build-system
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "babel";
  version = "2.19.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-/d0su7rHwpmvPCiAviNgnDMb2U8JErrKbLCr/gVN/Cc=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"hatchling~=1.27.0"' '"hatchling"'
  '';

  build-system = [ hatchling ];

  pythonImportsCheck = [ "babel" ];

  meta = {
    description = "Collection of internationalizing tools";
    homepage = "https://babel.pocoo.org/";
    license = lib.licenses.bsd3;
    mainProgram = "pybabel";
  };
})
