{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "docstring-parser";
  version = "0.18.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "rr-";
    repo = "docstring_parser";
    tag = finalAttrs.version;
    hash = "sha256-6jkPo3GPV8lfkLayVb6l+kD5DV/rAmtmSyi3VV/FoFc=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "docstring_parser" ];

  meta = {
    description = "Parse Python docstrings in various flavors";
    homepage = "https://github.com/rr-/docstring_parser";
    license = lib.licenses.mit;
  };
})
