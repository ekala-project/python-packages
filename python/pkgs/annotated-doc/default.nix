{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pdm-backend,
}:

buildPythonPackage (finalAttrs: {
  pname = "annotated-doc";
  version = "0.0.6";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fastapi";
    repo = "annotated-doc";
    tag = finalAttrs.version;
    hash = "sha256-9Pz44qpvyrLMMZkGeS+FPIXshBd39Hp9B3VlY0aukuc=";
  };

  build-system = [ pdm-backend ];

  pythonImportsCheck = [ "annotated_doc" ];

  meta = {
    description = "Document parameters, class attributes, return types, and variables inline, with Annotated";
    homepage = "https://github.com/fastapi/annotated-doc";
    license = lib.licenses.mit;
  };
})
