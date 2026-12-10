{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "adafruit-pureio";
  version = "1.1.13";
  pyproject = true;

  src = fetchPypi {
    pname = "adafruit_pureio";
    inherit (finalAttrs) version;
    hash = "sha256-lTUcgaLvfrTTdNlQrHCl9b9jWpdlm7OmTOjPYARdqYc=";
  };

  build-system = [ setuptools-scm ];

  # Physical SMBus is not present

  pythonImportsCheck = [ "Adafruit_PureIO" ];

  meta = {
    description = "Python interface to Linux IO including I2C and SPI";
    homepage = "https://github.com/adafruit/Adafruit_Python_PureIO";
    license = lib.licenses.mit;
  };
})
