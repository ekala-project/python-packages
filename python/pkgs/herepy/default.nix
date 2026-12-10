{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  httpx2,
  requests,
  pytestCheckHook,
  responses,
}:

buildPythonPackage (finalAttrs: {
  pname = "herepy";
  version = "3.7.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "abdullahselek";
    repo = "HerePy";
    tag = finalAttrs.version;
    hash = "sha256-eOLXrNxfkuLTsbZaW5CKR+0OINPQjruT7jRXMQG2mwE=";
  };

  build-system = [ hatchling ];

  pythonRelaxDeps = [ "httpx2" ];

  dependencies = [
    httpx2
    requests
  ];

  nativeCheckInputs = [
    pytestCheckHook
    responses
  ];

  pythonImportsCheck = [ "herepy" ];

  meta = {
    description = "Library that provides a Python interface to the HERE APIs";
    homepage = "https://github.com/abdullahselek/HerePy";
    license = lib.licenses.mit;
  };
})
