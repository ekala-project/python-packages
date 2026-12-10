{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  lxml,
  typer,
}:

buildPythonPackage (finalAttrs: {
  pname = "doclang";
  version = "0.11.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-82DvhDPnidOT0Lzdcxyb7wx0qAUYy2Mhqve7cUKnJ6Q=";
  };

  build-system = [ setuptools ];

  dependencies = [
    lxml
    typer
  ];

  pythonImportsCheck = [ "doclang" ];

  meta = {
    description = "DocLang reference toolkit";
    homepage = "https://github.com/doclang-project/doclang";
    changelog = "https://github.com/doclang-project/doclang/blob/main/CHANGELOG.md";
    license = lib.licenses.asl20;
  };
})
