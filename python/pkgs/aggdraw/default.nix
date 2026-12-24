{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  packaging,
  setuptools,
  pkgconfig,
  freetype,
  pkg-config,
  pillow,
}:

buildPythonPackage (finalAttrs: {
  pname = "aggdraw";
  version = "1.5.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pytroll";
    repo = "aggdraw";
    tag = "v${finalAttrs.version}";
    hash = "sha256-jOX13K49xvTd8iri1IIr47asDE8eMD9VKUkU8/oJ5kU=";
  };

  build-system = [
    packaging
    setuptools
    pkgconfig
  ];

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ freetype ];

  dependencies = [ pillow ];

  pythonImportsCheck = [ "aggdraw" ];

  meta = {
    description = "High quality drawing interface for PIL";
    homepage = "https://github.com/pytroll/aggdraw";
    license = lib.licenses.mit;
  };
})
