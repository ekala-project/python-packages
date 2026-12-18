{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  hypothesis,
  jsonschema,
  pytest-cov-stub,
}:

buildPythonPackage (finalAttrs: {
  pname = "hypothesis-jsonschema";
  version = "0.23.2";
  pyproject = true;

  # no git tags
  src = fetchPypi {
    pname = "hypothesis_jsonschema";
    inherit (finalAttrs) version;
    hash = "sha256-Q6XyHGf3zczW4+DRMAy1Jhvt5sBG4+/4pzwJS0r992E=";
  };

  build-system = [
    setuptools
  ];

  # upstream requires hypothesis>=6.170.10
  pythonRelaxDeps = [ "hypothesis" ];

  dependencies = [
    hypothesis
    jsonschema
  ];

  pythonImportsCheck = [
    "hypothesis_jsonschema"
  ];

  meta = {
    description = "Generate test data from JSON schemata with Hypothesis";
    homepage = "https://github.com/Zac-HD/hypothesis-jsonschema";
    license = lib.licenses.mpl20;
  };
})
