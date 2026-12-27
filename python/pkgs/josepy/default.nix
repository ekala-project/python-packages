{
  lib,
  fetchPypi,
  buildPythonPackage,
  poetry-core,
  cryptography,
}:

buildPythonPackage (finalAttrs: {
  pname = "josepy";
  version = "2.4.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-j92bkwMQKt/fCDNfLvDquDDeatqjqajvLgZGG/Vq6Ts=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    cryptography
  ];

  pythonImportsCheck = [ "josepy" ];

  meta = {
    homepage = "https://github.com/certbot/josepy";
    description = "JOSE protocol implementation in Python";
    license = lib.licenses.asl20;
  };
})
