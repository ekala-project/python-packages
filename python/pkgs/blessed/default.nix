{
  lib,
  fetchPypi,
  buildPythonPackage,
  flit-core,
  jinxed,
  wcwidth,
}:

buildPythonPackage (finalAttrs: {
  pname = "blessed";
  version = "1.53.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-U5JxLEvoQHH4HLcw4hNd+2skQEc5UlNloQ6nRHywmi8=";
  };

  build-system = [ flit-core ];

  # wcwidth 0.8.3 already provides the APIs blessed uses
  # upstream bumped the jinxed lower bound to 2.1.1; relax until jinxed is updated
  pythonRelaxDeps = [
    "jinxed"
    "wcwidth"
  ];

  dependencies = [
    jinxed
    wcwidth
  ];

  pythonImportsCheck = [ "blessed" ];

  meta = {
    homepage = "https://github.com/jquast/blessed";
    description = "Thin, practical wrapper around terminal capabilities in Python";
    license = lib.licenses.mit;
  };
})
