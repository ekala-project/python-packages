{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  requests,
  ciso8601,
}:

buildPythonPackage (finalAttrs: {
  pname = "dwdwfsapi";
  version = "1.2.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-Xj1SUPmtZ773+trXkdvZK+uUF1+wmUnMlRltsCmhtCM=";
  };

  build-system = [ hatchling ];

  dependencies = [
    requests
    ciso8601
  ];

  # All tests require network access

  pythonImportsCheck = [ "dwdwfsapi" ];

  meta = {
    description = "Python client to retrieve data provided by DWD via their geoserver WFS API";
    homepage = "https://github.com/stephan192/dwdwfsapi";
    license = lib.licenses.mit;
  };
})
