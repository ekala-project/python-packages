{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  hatchling,

  # dependencies
  chardet,
  jinja2,
  pluggy,
  pygments,
}:

buildPythonPackage (finalAttrs: {
  pname = "diff_cover";
  version = "11.0.5";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-lnE/sIenFMM8mpSuiCHKs5VLRbYw5k+znMqRbHO22pk=";
  };

  build-system = [ hatchling ];

  dependencies = [
    chardet
    jinja2
    pluggy
    pygments
  ];

  pythonImportsCheck = [ "diff_cover" ];

  meta = {
    description = "Automatically find diff lines that need test coverage";
    homepage = "https://github.com/Bachmann1234/diff-cover";
    license = lib.licenses.asl20;
  };
})
