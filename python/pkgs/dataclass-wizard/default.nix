{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-mock,
  python-dotenv,
  pythonAtLeast,
  pytimeparse,
  pyyaml,
  setuptools,
  typing-extensions,
  tomli-w,
}:

buildPythonPackage (finalAttrs: {
  pname = "dataclass-wizard";
  version = "1.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "rnag";
    repo = "dataclass-wizard";
    tag = "v${finalAttrs.version}";
    hash = "sha256-tp7GnkCFCSnP13MKMO5rOkzrlTOuLCh/Zjfgz/Whgs0=";
  };

  build-system = [ setuptools ];

  dependencies = [ typing-extensions ];

  optional-dependencies = {
    dotenv = [ python-dotenv ];
    timedelta = [ pytimeparse ];
    toml = [ tomli-w ];
    yaml = [ pyyaml ];
  };
  pythonImportsCheck = [ "dataclass_wizard" ];

  meta = {
    description = "Wizarding tools for interacting with the Python dataclasses module";
    homepage = "https://github.com/rnag/dataclass-wizard";
    license = lib.licenses.asl20;
    mainProgram = "wiz";
  };
})
