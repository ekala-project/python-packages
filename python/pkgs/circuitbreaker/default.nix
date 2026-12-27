{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "circuitbreaker";
  version = "2.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fabfuel";
    repo = "circuitbreaker";
    tag = finalAttrs.version;
    hash = "sha256-DkX4eRbzX65LF9MK7czjEFvvP9QtRT7Lcm2so64SJ0U=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "circuitbreaker" ];

  meta = {
    description = "Python Circuit Breaker implementation";
    homepage = "https://github.com/fabfuel/circuitbreaker";
    license = lib.licenses.bsd3;
  };
})
