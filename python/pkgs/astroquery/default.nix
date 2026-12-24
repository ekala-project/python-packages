{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  astropy,
  numpy,
  requests,
  keyring,
  beautifulsoup4,
  html5lib,
  pyvo,
  setuptools_80,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "astroquery";
  version = "0.4.12";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "astropy";
    repo = "astroquery";
    tag = "v${finalAttrs.version}";
    hash = "sha256-E0P2XETP0gF7ezZUKwfytpVuQgujWq380b4uBgy8SUQ=";
  };

  build-system = [
    setuptools_80
    setuptools-scm
  ];

  dependencies = [
    astropy
    numpy
    requests
    keyring
    beautifulsoup4
    html5lib
    pyvo
  ];

  pythonImportsCheck = [ "astroquery" ];

  meta = {
    description = "Functions and classes to access online data resources";
    homepage = "https://astroquery.readthedocs.io/";
    license = lib.licenses.bsd3;
  };
})
