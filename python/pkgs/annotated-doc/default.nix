{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pdm-backend,
}:

buildPythonPackage (finalAttrs: {
  pname = "annotated-doc";
  version = "0.0.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fastapi";
    repo = "annotated-doc";
    tag = finalAttrs.version;
    hash = "sha256-AZjaLiRIm0SQ7giUOfofq+XrvCQNp93g2ufoOvU8Zuk=";
  };

  build-system = [ pdm-backend ];

  pythonImportsCheck = [ "annotated_doc" ];

  meta = {
    description = "Document parameters, class attributes, return types, and variables inline, with Annotated";
    homepage = "https://github.com/fastapi/annotated-doc";
    license = lib.licenses.mit;
  };
})
