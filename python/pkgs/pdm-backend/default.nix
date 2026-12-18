{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
}:

buildPythonPackage (finalAttrs: {
  pname = "pdm-backend";
  version = "2.5.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pdm-project";
    repo = "pdm-backend";
    tag = finalAttrs.version;
    hash = "sha256-SQQU7hY1WQhMRa72NL5zCtXam1UlwR4RhP6Hng2adZI=";
  };

  env.PDM_BUILD_SCM_VERSION = finalAttrs.version;

  pythonImportsCheck = [ "pdm.backend" ];
  setupHook = ./setup-hook.sh;

  meta = {
    homepage = "https://github.com/pdm-project/pdm-backend";
    description = "Yet another PEP 517 backend";
    license = lib.licenses.mit;
  };
})
