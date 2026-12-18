{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  setuptools,
  defusedxml,
  doclang,
  jsonref,
  jsonschema,
  latex2mathml,
  pandas,
  pillow,
  pydantic,
  pydantic-settings,
  pyyaml,
  requests,
  semchunk,
  tabulate,
  transformers,
  tree-sitter,
  typer,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "docling-core";
  version = "2.110.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "docling-project";
    repo = "docling-core";
    tag = "v${finalAttrs.version}";
    hash = "sha256-xJntt8uAztNJ2c2y3xNe1QRENv7kVVqV9D74mFGot3Q=";
  };

  build-system = [
    poetry-core
    setuptools
  ];

  pythonRelaxDeps = [
    "defusedxml"
    "pillow"
    "typer"
  ];

  dependencies = [
    defusedxml
    doclang
    jsonref
    jsonschema
    latex2mathml
    pandas
    pillow
    pydantic
    pydantic-settings
    pyyaml
    requests
    semchunk
    tabulate
    transformers
    tree-sitter
    typer
    typing-extensions
  ];

  pythonImportsCheck = [ "docling_core" ];

  meta = {
    description = "Python library to define and validate data types in Docling";
    homepage = "https://github.com/docling-project/docling-core";
    license = lib.licenses.mit;
  };
})
