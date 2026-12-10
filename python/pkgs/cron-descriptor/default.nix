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
  version = "2.3.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Salamek";
    repo = "cron-descriptor";
    tag = finalAttrs.version;
    hash = "sha256-Upz4Whh3ufjVf2/zmg/GwqiApm75F3A68P1rzcU5uO0=";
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
