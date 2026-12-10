{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatchling,
  cryptography,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "jwcrypto";
  version = "1.6.3";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-oefGv//EDFfimUJxg07tG6hxhLHCEaHIF6KOzIiw9Wk=";
  };

  build-system = [ hatchling ];

  dependencies = [
    cryptography
    typing-extensions
  ];

  pythonImportsCheck = [ "jwcrypto" ];

  meta = {
    homepage = "https://github.com/latchset/jwcrypto";
    description = "Implementation of JOSE Web standards";
    license = lib.licenses.lgpl3Plus;
  };
})
