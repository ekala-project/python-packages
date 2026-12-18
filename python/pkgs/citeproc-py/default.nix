{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  versioneer,
  rnc2rng,
  lxml,
}:

buildPythonPackage (finalAttrs: {
  pname = "citeproc-py";
  version = "0.13.0";
  pyproject = true;

  src = fetchPypi {
    pname = "citeproc_py";
    inherit (finalAttrs) version;
    hash = "sha256-+JvLc2b2PT7ryrZmZ76BvnXWK25uBQ5YUED+Odp+Kpc=";
  };

  build-system = [
    setuptools
    versioneer
    rnc2rng
    lxml
  ];

  dependencies = [ lxml ];

  pythonImportsCheck = [ "citeproc" ];

  meta = {
    description = "Citation Style Language (CSL) parser for Python";
    homepage = "https://github.com/citeproc-py/citeproc-py";
    license = lib.licenses.bsd2;
  };
})
