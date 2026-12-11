{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  setuptools-scm,
  pytz,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyrfc3339";
  version = "2.1.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-h6jIVn2pa2GOVgTpqem/bqqpz2dhgbeO22PSmgDxEPk=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [ pytz ];

  pythonImportsCheck = [ "pyrfc3339" ];

  meta = {
    homepage = "https://github.com/kurtraschke/pyRFC3339";
    description = "Generate and parse RFC 3339 timestamps";
    license = lib.licenses.mit;
  };
})
