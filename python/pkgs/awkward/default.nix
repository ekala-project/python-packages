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
  version = "2.15.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "scikit-hep";
    repo = "awkward";
    tag = "v${finalAttrs.version}";
    hash = "sha256-+AicWJBm3doo5URxFkPfgDtPsi7/htWEJPK8JxzUEjg=";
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
