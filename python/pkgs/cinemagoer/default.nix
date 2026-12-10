{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  lxml,
  sqlalchemy,
  python,
}:

buildPythonPackage (finalAttrs: {
  pname = "cinemagoer";
  version = "2026.11.29";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cinemagoer";
    repo = "cinemagoer";
    rev = "${finalAttrs.version}"; # No tag
    hash = "sha256-MOYTT8KTpjyyCwhFCdu8/0kvxSIQBMih3/94JUrqYiQ=";
  };

  pythonRelaxDeps = [
    "lxml"
  ];

  build-system = [ setuptools ];

  dependencies = [
    lxml
    sqlalchemy
  ];

  preBuild = ''
    ${python.interpreter} rebuildmo.py
  '';

  # Tests require networking, and https://github.com/cinemagoer/cinemagoer/issues/240

  pythonImportsCheck = [ "imdb" ]; # Former "imdbpy", upstream is yet to rename here

  meta = {
    description = "Python package for retrieving and managing the data of the IMDb movie database about movies and people";
    downloadPage = "https://github.com/cinemagoer/cinemagoer/";
    homepage = "https://cinemagoer.github.io/";
    license = lib.licenses.gpl2Only;
  };
})
