{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  hatchling,
  # dependencies
  aiohttp,
  cryptography,
  http-ece,
  protobuf,
}:

buildPythonPackage (finalAttrs: {
  pname = "firebase-messaging";
  version = "0.4.5";
  pyproject = true;

  src = fetchPypi {
    pname = "firebase_messaging";
    inherit (finalAttrs) version;
    hash = "sha256-EfGVCeqDnlP5ldk9JdY6ShOFVyo3/Cz/LBs4lTTLgPE=";
  };

  build-system = [ hatchling ];

  pythonRelaxDeps = [ "http-ece" ];

  dependencies = [
    aiohttp
    cryptography
    http-ece
    protobuf
  ];

  pythonImportsCheck = [ "firebase_messaging" ];

  meta = {
    description = "Library to subscribe to GCM/FCM and receive notifications";
    homepage = "https://github.com/sdb9696/firebase-messaging";
    license = lib.licenses.mit;
  };
})
