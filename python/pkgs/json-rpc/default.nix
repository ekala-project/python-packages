{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "json-rpc";
  version = "1.15.3";
  pyproject = true;

  src = fetchPypi {
    pname = "json_rpc";
    inherit (finalAttrs) version;
    hash = "sha256-UIiEWe+TeCnEzxO9/fc0Fj0uiSfdVB8EW3ljilb61FA=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "jsonrpc" ];

  meta = {
    description = "JSON-RPC 1/2 transport implementation";
    homepage = "https://github.com/pavlov99/json-rpc";
    license = lib.licenses.mit;
  };
})
