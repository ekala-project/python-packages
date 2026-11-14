{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  uv-dynamic-versioning,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiolimiter";
  version = "1.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mjpieters";
    repo = "aiolimiter";
    tag = "v${finalAttrs.version}";
    hash = "sha256-kQ4FMmx5bQnEd0ms4Z89tMYlhub5xVfAcuH+/1mu1E4=";
  };

  build-system = [
    hatchling
    uv-dynamic-versioning
  ];

  pythonImportsCheck = [ "aiolimiter" ];

  meta = {
    description = "Implementation of a rate limiter for asyncio";
    homepage = "https://github.com/mjpieters/aiolimiter";
    license = lib.licenses.mit;
  };
})
