{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "jsonrpclib-pelix";
  version = "1.2.1";
  pyproject = true;

  src = fetchPypi {
    pname = "jsonrpclib_pelix";
    inherit (finalAttrs) version;
    hash = "sha256-9nNFQUSxVP+BToaY8yyIaFtVH1yU7It3xNqwcovvpa4=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "jsonrpclib" ];

  meta = {
    homepage = "https://pypi.org/project/jsonrpclib-pelix/";
    description = "JSON RPC client library - Pelix compatible fork";
    license = lib.licenses.asl20;
  };
})
