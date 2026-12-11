{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "phonenumbers";
  version = "9.0.45";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-ll3m/fEPX28ieBVK1GFxMgT3Xhl/n6gkRxDFKAikh5Q=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "phonenumbers" ];

  meta = {
    description = "Python module for handling international phone numbers";
    homepage = "https://github.com/daviddrysdale/python-phonenumbers";
    license = lib.licenses.asl20;
  };
})
