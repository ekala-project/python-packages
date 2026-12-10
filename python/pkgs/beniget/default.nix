{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  gast,
}:

buildPythonPackage (finalAttrs: {
  pname = "beniget";
  version = "0.5.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-l21AxvImUNEzsAKR5v46uOmFCoO6Eh2DTqXHTbf2bA0=";
  };

  build-system = [ setuptools ];

  dependencies = [ gast ];

  pythonImportsCheck = [ "beniget" ];

  meta = {
    description = "Extract semantic information about static Python code";
    homepage = "https://github.com/serge-sans-paille/beniget";
    license = lib.licenses.bsd3;
  };
})
