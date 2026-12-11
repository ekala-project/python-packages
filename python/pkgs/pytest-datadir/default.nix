{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytest,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-datadir";
  version = "1.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "gabrielcnr";
    repo = "pytest-datadir";
    tag = "v${finalAttrs.version}";
    hash = "sha256-q15xlRzn8/9VQfAuEomzrR/i/czQwFyDroBnJxJLKpA=";
  };

  nativeBuildInputs = [
    setuptools
    setuptools-scm
  ];

  buildInputs = [ pytest ];

  pythonImportsCheck = [ "pytest_datadir" ];

  meta = {
    description = "Pytest plugin for manipulating test data directories and files";
    homepage = "https://github.com/gabrielcnr/pytest-datadir";
    license = lib.licenses.mit;
  };
})
