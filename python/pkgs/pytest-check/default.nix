{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatchling,
  pytest,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest_check";
  version = "3.2.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-/6vETA35o/6F5Ysr0FiVZ30qnAoyKY4WtrmwEDz5w8M=";
  };

  build-system = [ hatchling ];

  dependencies = [ pytest ];

  pythonImportsCheck = [ "pytest_check" ];

  meta = {
    description = "Pytest plugin allowing multiple failures per test";
    homepage = "https://github.com/okken/pytest-check";
    license = lib.licenses.mit;
  };
})
