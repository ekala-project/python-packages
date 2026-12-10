{
  lib,
  buildPythonPackage,
  fetchPypi,
  pycryptodome,
  requests,
  setuptools,
  websocket-client,
}:

buildPythonPackage (finalAttrs: {
  pname = "binance-connector";
  version = "3.13.0";
  pyproject = true;

  src = fetchPypi {
    pname = "binance_connector";
    inherit (finalAttrs) version;
    hash = "sha256-hBpYm4HF7ah0tUFDoNQ20C7N+B3P8abiO2OAZiCZwAQ=";
  };

  build-system = [ setuptools ];

  dependencies = [
    requests
    pycryptodome
    websocket-client
  ];

  pythonImportsCheck = [
    "binance.spot"
    "binance.websocket"
  ];

  meta = {
    description = "Simple connector to Binance Public API";
    homepage = "https://github.com/binance/binance-connector-python";
    license = lib.licenses.mit;
  };
})
