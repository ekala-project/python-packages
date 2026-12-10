{
  lib,
  fetchPypi,
  buildPythonPackage,
  poetry-core,
  cryptography,
}:

buildPythonPackage (finalAttrs: {
  pname = "fido2";
  version = "2.3.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-WeSd+B2PRxlmZI5pS+AvIafKLk6y+sOgPabbjFSqVtg=";
  };

  build-system = [ poetry-core ];

  dependencies = [ cryptography ];

  pythonImportsCheck = [ "fido2" ];

  meta = {
    homepage = "https://github.com/Yubico/python-fido2";
    description = "Provides library functionality for FIDO 2.0, including communication with a device over USB";
    license = lib.licenses.bsd2;
  };
})
