{
  lib,
  attrs,
  buildPythonPackage,
  fetchFromGitHub,
  pytest,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-docker";
  version = "3.2.6";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "avast";
    repo = "pytest-docker";
    tag = "v${finalAttrs.version}";
    hash = "sha256-0yLXdyuN9jJdFh97S8giPTsZMBYaAcyc0slJ2cEXXRU=";
  };

  build-system = [ setuptools ];

  buildInputs = [ pytest ];

  dependencies = [ attrs ];

  pythonImportsCheck = [ "pytest_docker" ];

  meta = {
    description = "Docker-based integration tests";
    homepage = "https://github.com/avast/pytest-docker";
    license = lib.licenses.mit;
  };
})
