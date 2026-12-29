{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  libiconv,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "python-calamine";
  version = "0.12.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "dimastbk";
    repo = "python-calamine";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Z0ieN2lOObSQ22Zx+Ctw8SuBu2O/aPO5n2eBUrIFhyY=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-4V9xu6I3zT5AvpyTfVvl6hLoTirRXtP2gZhZ2S8v3Lk=";
  };

  buildInputs = [ libiconv ];

  build-system = [
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
  ];

  pythonImportsCheck = [ "python_calamine" ];

  meta = {
    description = "Python binding for calamine";
    homepage = "https://github.com/dimastbk/python-calamine";
    license = lib.licenses.mit;
    mainProgram = "python-calamine";
  };
})
