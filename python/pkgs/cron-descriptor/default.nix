{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  setuptools,
  babel,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "cron-descriptor";
  version = "2.3.21";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Salamek";
    repo = "cron-descriptor";
    tag = finalAttrs.version;
    hash = "sha256-NR/ILHjY1IwwiIRJs4FC3gL6eK4BsqhbF8Hu0yk0+jc=";
  };

  build-system = [ setuptools ];

  dependencies = [
    babel
    typing-extensions
  ];
  pythonImportsCheck = [ "cron_descriptor" ];

  meta = {
    description = "Library that converts cron expressions into human readable strings";
    homepage = "https://github.com/Salamek/cron-descriptor";
    license = lib.licenses.mit;
  };
})
