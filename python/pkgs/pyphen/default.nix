{
  lib,
  fetchPypi,
  buildPythonPackage,
  flit-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyphen";
  version = "0.19.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-ayCk9utnb56ta3bMqIOhWPZ92ZsWew0Fr//MgIWwPVU=";
  };

  build-system = [ flit-core ];

  pythonImportsCheck = [ "pyphen" ];

  meta = {
    description = "Module to hyphenate text";
    homepage = "https://github.com/Kozea/Pyphen";
    license = lib.licenses.lgpl21;
  };
})
