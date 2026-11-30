{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pymeeus,
  pytz,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "convertdate";
  version = "2.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fitnr";
    repo = "convertdate";
    tag = "v${finalAttrs.version}";
    hash = "sha256-zxcEIqCdEIG+tRGGFqeZDy2DNLbq/CNifK35bRyqEcU=";
  };

  build-system = [ setuptools ];

  dependencies = [
    pymeeus
    pytz
  ];
  pythonImportsCheck = [ "convertdate" ];

  meta = {
    description = "Utils for converting between date formats and calculating holidays";
    homepage = "https://github.com/fitnr/convertdate";
    license = lib.licenses.mit;
    mainProgram = "censusgeocode";
  };
})
