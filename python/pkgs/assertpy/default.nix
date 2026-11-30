{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "assertpy";
  version = "2.36.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "assertpy";
    repo = "assertpy";
    tag = "v${finalAttrs.version}";
    hash = "sha256-qN9HN9wKnuy7f8polHF5kvYfEYM5yywL2WrpNvx+2T0=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "assertpy" ];

  meta = {
    description = "Simple assertion library for unit testing with a fluent API";
    homepage = "https://github.com/assertpy/assertpy";
    license = lib.licenses.bsd3;
  };
})
