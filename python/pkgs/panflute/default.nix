{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  click,
  pyyaml,
}:

buildPythonPackage (finalAttrs: {
  pname = "panflute";
  version = "3.0.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-eTNTihdE9DS+LYimKE3cxlNkKqL00fgTalb2Pcslryo=";
  };

  build-system = [ setuptools ];

  dependencies = [
    click
    pyyaml
  ];

  pythonImportsCheck = [ "panflute" ];

  meta = {
    description = "Pythonic alternative to John MacFarlane's pandocfilters";
    homepage = "https://scorreia.com/software/panflute";
    license = lib.licenses.bsd3;
  };
})
