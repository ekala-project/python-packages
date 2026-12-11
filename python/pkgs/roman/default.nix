{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "roman";
  version = "5.3.post0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-3ugPMRZBYCs1YvBpPxWld+o4eiTHJGBQJamroLwdxvc=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools >= 78.1.1,< 82"' '"setuptools"'
  '';

  build-system = [ setuptools ];

  pythonImportsCheck = [ "roman" ];

  meta = {
    description = "Integer to Roman numerals converter";
    homepage = "https://pypi.org/project/roman/";
    license = lib.licenses.zpl21;
  };
})
