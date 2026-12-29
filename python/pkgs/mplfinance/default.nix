{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  matplotlib,
  pandas,
  six,
}:

buildPythonPackage (finalAttrs: {
  pname = "mplfinance";
  version = "0.12.10b0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-faFQtYUapRGa1uBrVeSDOLYZu2dz8bhd9d5npf/ZF78=";
  };

  build-system = [ setuptools ];

  dependencies = [
    matplotlib
    pandas
    six
  ];

  # tests are only included on GitHub where this version misses a tag
  # and half of them fail

  pythonImportsCheck = [ "mplfinance" ];

  meta = {
    description = "Matplotlib utilities for the visualization, and visual analysis, of financial data";
    homepage = "https://github.com/matplotlib/mplfinance";
    license = lib.licenses.bsd3;
  };
})
