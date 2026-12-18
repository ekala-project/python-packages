{
  buildPythonPackage,
  fetchPypi,
  setuptools,
  cryptography,
  python-dateutil,
  pbr,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyghmi";
  version = "1.6.20";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-W2aY32LjRfoZ5h6BHUFpK57xUvJ5Ujz8Y/PpVfRbHJ8=";
  };

  build-system = [
    pbr
    setuptools
  ];

  dependencies = [
    cryptography
    python-dateutil
  ];

  pythonImportsCheck = [ "pyghmi" ];

})
