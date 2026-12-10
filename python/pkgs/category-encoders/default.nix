{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  poetry-core,
  setuptools,

  # dependencies
  importlib-resources,
  numpy,
  pandas,
  patsy,
  scikit-learn,
  scipy,
  statsmodels,
}:
buildPythonPackage (finalAttrs: {
  pname = "category-encoders";
  version = "2.12.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "scikit-learn-contrib";
    repo = "category_encoders";
    tag = "v${finalAttrs.version}";
    hash = "sha256-o3532i/huCpvg2FCLI7RwxBTgXX0LraESYzsY9oy6/A=";
  };

  build-system = [
    poetry-core
    setuptools
  ];

  dependencies = [
    importlib-resources
    numpy
    pandas
    patsy
    scikit-learn
    scipy
    statsmodels
  ];
  pythonImportsCheck = [
    "category_encoders"
  ];

  meta = {
    description = "Library for sklearn compatible categorical variable encoders";
    homepage = "https://github.com/scikit-learn-contrib/category_encoders";
    license = lib.licenses.bsd3;
  };
})
