{
  lib,
  attrs,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  hatch-vcs,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "cattrs";
  version = "26.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-attrs";
    repo = "cattrs";
    tag = "v${finalAttrs.version}";
    hash = "sha256-MgG6Plq/IPIRpiQ6Uk1VqS0FV9++jBjiFeakQTeuMuA=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [
    attrs
    typing-extensions
  ];

  pythonImportsCheck = [ "cattr" ];

  meta = {
    description = "Python custom class converters for attrs";
    homepage = "https://github.com/python-attrs/cattrs";
    license = with lib.licenses; [ mit ];
  };
})
