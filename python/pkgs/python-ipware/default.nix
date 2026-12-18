{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-fancy-pypi-readme,
}:

buildPythonPackage (finalAttrs: {
  pname = "python-ipware";
  version = "5.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "python_ipware";
    inherit (finalAttrs) version;
    hash = "sha256-e/xDuQ+BspQs71hu/ESRy8XE6Nh4HlaKRh6eg0Ln1oM=";
  };

  build-system = [
    hatchling
    hatch-fancy-pypi-readme
  ];

  pythonImportsCheck = [ "python_ipware" ];

  meta = {
    description = "Python package for server applications to retrieve client's IP address";
    homepage = "https://github.com/un33k/python-ipware";
    license = lib.licenses.mit;
  };
})
