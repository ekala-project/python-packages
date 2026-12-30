{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  opencv4,
}:

buildPythonPackage (finalAttrs: {
  version = "0.5.4";
  pyproject = true;
  pname = "imutils";

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    sha256 = "03827a9fca8b5c540305c0844a62591cf35a0caec199cb0f2f0a4a0fb15d8f24";
  };

  # OpenCV 5 moved BRISK into xfeatures2d (contrib)
  patches = [ ./opencv5-brisk.patch ];

  build-system = [ setuptools ];

  dependencies = [ opencv4 ];

  # no tests

  pythonImportsCheck = [
    "imutils"
    "imutils.video"
    "imutils.io"
    "imutils.feature"
    "imutils.face_utils"
  ];

  meta = {
    homepage = "https://github.com/jrosebr1/imutils";
    description = "Series of convenience functions to make basic image processing functions";
    mainProgram = "range-detector";
    license = lib.licenses.mit;
  };
})
