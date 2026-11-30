{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  wrapt,
}:

buildPythonPackage (finalAttrs: {
  pname = "deprecated";
  version = "3.0.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "tantale";
    repo = "deprecated";
    tag = "v${finalAttrs.version}";
    hash = "sha256-cW2KHJ5MPyxWtZ792H/Whk0nIcUo1PDNkIzMMQ5d+ao=";
  };

  build-system = [ hatchling ];

  dependencies = [ wrapt ];

  pythonImportsCheck = [ "deprecated" ];

  meta = {
    homepage = "https://github.com/tantale/deprecated";
    description = "Python @deprecated decorator to deprecate old python classes, functions or methods";
    license = lib.licenses.mit;
  };
})
