{
  lib,
  buildPythonPackage,
  cadwyn,
  hatchling,
  pydantic,
  typing-extensions,
  typing-inspection,
}:

buildPythonPackage {
  pname = "cadwyn-core";
  inherit (cadwyn) version src;
  pyproject = true;

  sourceRoot = "${cadwyn.src.name}/cadwyn-core";

  build-system = [ hatchling ];

  dependencies = [
    pydantic
    typing-extensions
    typing-inspection
  ];

  pythonImportsCheck = [ "cadwyn_core" ];

  meta = {
    description = "Cadwyn's Stripe-like API versioning without FastAPI";
    homepage = "https://github.com/zmievsa/cadwyn/tree/main/cadwyn-core";
    license = lib.licenses.mit;
  };
}
