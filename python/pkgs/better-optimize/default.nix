{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  numpy,
  setuptools,
  versioneer,
  # dependencies
  joblib,
  pandas,
  rich,
  scipy,
  threadpoolctl,
}:

buildPythonPackage (finalAttrs: {
  pname = "better-optimize";
  version = "0.5.1";
  pyproject = true;

  src = fetchPypi {
    pname = "better_optimize";
    inherit (finalAttrs) version;
    hash = "sha256-5q32Rz5OQW16v2QskDcBsUgu87L7Rgf68lPpC7oQ6dA=";
  };

  build-system = [
    numpy
    setuptools
    versioneer
  ];

  # upstream wants scipy>=1.18; the package set has 1.17
  pythonRelaxDeps = [ "scipy" ];

  dependencies = [
    joblib
    numpy
    pandas
    rich
    scipy
    threadpoolctl
  ];

  pythonImportsCheck = [ "better_optimize" ];

  meta = {
    description = "Drop-in replacement for scipy optimize functions with quality of life improvements";
    homepage = "https://github.com/jessegrabowski/better_optimize";
    license = lib.licenses.mit;
  };
})
