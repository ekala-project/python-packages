{
  lib,
  buildPythonPackage,
  fetchPypi,
  python-dateutil,
  setuptools,
  typing-extensions,
  tzdata,
}:

buildPythonPackage (finalAttrs: {
  pname = "faker";
  version = "40.69.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-HMulWrf83UfP8Y2eZFQTDnALN4XC1HI9ZsgYDkiDZl4=";
  };

  build-system = [ setuptools ];

  dependencies = [
    python-dateutil
    typing-extensions
    tzdata
  ];

  pythonImportsCheck = [ "faker" ];

  meta = {
    description = "Python library for generating fake user data";
    mainProgram = "faker";
    homepage = "http://faker.rtfd.org";
    license = lib.licenses.mit;
  };
})
