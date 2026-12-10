{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "probatio";
  version = "0.13.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-tZQd/baNgT++SVUdiAKyQcR3T3Vv5R397brTPid5c3M=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "probatio" ];

  meta = {
    description = "Modern Python data validation library";
    homepage = "https://github.com/frenck/probatio";
    changelog = "https://github.com/frenck/probatio/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
  };
})
