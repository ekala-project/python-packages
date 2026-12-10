{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,

  # build-system
  hatchling,
  versioningit,

  # dependencies
  jinja2,
  jsonschema,
  narwhals,
  numpy,
  packaging,
  pandas,
  toolz,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "altair";
  version = "6.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "altair-viz";
    repo = "altair";
    tag = "v${finalAttrs.version}";
    hash = "sha256-C/SN6CnFngCxARD9Rh+vRoAGzzfW9OzzFItiVw1qhIk=";
  };

  build-system = [
    hatchling
    versioningit
  ];

  dependencies = [
    jinja2
    jsonschema
    narwhals
    numpy
    packaging
    pandas
    toolz
  ]
  ++ lib.optionals (pythonOlder "3.14") [
    typing-extensions
  ];

  pythonImportsCheck = [ "altair" ];

  meta = {
    description = "Declarative statistical visualization library for Python";
    homepage = "https://altair-viz.github.io";
    downloadPage = "https://github.com/altair-viz/altair";
    license = lib.licenses.bsd3;
  };
})
