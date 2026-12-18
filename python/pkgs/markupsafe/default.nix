{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "markupsafe";
  version = "3.0.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pallets";
    repo = "markupsafe";
    tag = finalAttrs.version;
    hash = "sha256-RDjYVW0YlYVlha5cBcB7zjNN3zO3xS92DUhYJsNusfk=";
  };

  build-system = [ setuptools ];
  pythonImportsCheck = [ "markupsafe" ];
  meta = {
    description = "Implements a XML/HTML/XHTML Markup safe string";
    homepage = "https://palletsprojects.com/p/markupsafe/";
    license = lib.licenses.bsd3;
  };
})
