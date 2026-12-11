{
  lib,
  adlfs,
  appdirs,
  buildPythonPackage,
  databackend,
  fetchFromGitHub,
  fsspec,
  gcsfs,
  humanize,
  importlib-metadata,
  importlib-resources,
  jinja2,
  joblib,
  pandas,
  pyyaml,
  requests,
  s3fs,
  setuptools-scm,
  setuptools,
  typing-extensions,
  xxhash,
}:

buildPythonPackage (finalAttrs: {
  pname = "pins";
  version = "0.9.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "rstudio";
    repo = "pins-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-0P13Fy+9WvG/rwkT04wpU7P7ahzve4JkutK0y2O6Oak=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonRelaxDeps = [
    "fsspec"
  ];

  dependencies = [
    appdirs
    databackend
    fsspec
    humanize
    importlib-metadata
    importlib-resources
    jinja2
    joblib
    pandas
    pyyaml
    requests
    typing-extensions
    xxhash
  ];

  optional-dependencies = {
    aws = [ s3fs ];
    azure = [ adlfs ];
    gcs = [ gcsfs ];
  };
  meta = {
    description = "Module to publishes data, models and other Python objects";
    homepage = "https://github.com/rstudio/pins-python";
    license = lib.licenses.mit;
  };
})
