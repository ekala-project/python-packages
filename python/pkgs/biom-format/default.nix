{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  cython,
  numpy,
  setuptools,

  # dependencies
  click,
  h5py,
  pandas,
  scipy,

  # tests
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "biom-format";
  version = "2.1.18";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "biocore";
    repo = "biom-format";
    tag = finalAttrs.version;
    hash = "sha256-CrONCjg3m9Yz+O6L0+5h4bKrrICv1vVIsZ1MojlOqOE=";
  };

  build-system = [
    cython
    numpy
    setuptools
  ];

  dependencies = [
    click
    h5py
    numpy
    pandas
    scipy
  ];

  # make pytest resolve the package from $out
  # some tests don't work if we change the level of directory nesting
  preCheck = ''
    mkdir biom_tests
    mv biom/tests biom_tests/tests
    rm -r biom
  '';

  nativeCheckInputs = [ pytestCheckHook ];

  enabledTestPaths = [ "biom_tests/tests" ];

  pythonImportsCheck = [ "biom" ];

  meta = {
    description = "Biological Observation Matrix (BIOM) format";
    homepage = "http://biom-format.org/";
    downloadPage = "https://github.com/biocore/biom-format";
    license = lib.licenses.bsd3;
  };
})
