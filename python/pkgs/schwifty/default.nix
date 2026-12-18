{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  hatchling,
  hatch-vcs,
  iso3166,
  pycountry,
  rstr,
  # optional-dependencies
  pydantic,
}:

buildPythonPackage (finalAttrs: {
  pname = "schwifty";
  version = "2026.11.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-W6kkxnnRJl0FxEukvPDitPruXCc18BHAdhsCvE+Uj70=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [
    iso3166
    pycountry
    rstr
  ];
  optional-dependencies = {
    pydantic = [ pydantic ];
  };

  pythonImportsCheck = [ "schwifty" ];

  meta = {
    description = "Validate/generate IBANs and BICs";
    homepage = "https://github.com/mdomke/schwifty";
    license = lib.licenses.mit;
  };
})
