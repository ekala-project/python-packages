{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  hatch-fancy-pypi-readme,
  hatchling,
  # dependencies
  awkward-cpp,
  fsspec,
  numpy,
  packaging,
}:

buildPythonPackage (finalAttrs: {
  pname = "awkward";
  version = "2.16.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "scikit-hep";
    repo = "awkward";
    tag = "v${finalAttrs.version}";
    hash = "sha256-jL+n6FetGkyu0rg95CrYQ7UisObuz9J/claYxUp2CxM=";
  };

  build-system = [
    hatch-fancy-pypi-readme
    hatchling
  ];

  dependencies = [
    awkward-cpp
    fsspec
    numpy
    packaging
  ];

  dontUseCmakeConfigure = true;

  pythonImportsCheck = [ "awkward" ];

  meta = {
    description = "Manipulate JSON-like data with NumPy-like idioms";
    homepage = "https://github.com/scikit-hep/awkward";
    license = lib.licenses.bsd3;
  };
})
