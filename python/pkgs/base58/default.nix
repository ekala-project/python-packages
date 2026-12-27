{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "base58";
  version = "2.2.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-W5JgLIcAiuXwcGEeqraKdnSQhdzrsmyYR8W8iNlV8Vc=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "base58" ];

  meta = {
    description = "Base58 and Base58Check implementation";
    homepage = "https://github.com/keis/base58";
    license = lib.licenses.mit;
  };
})
