{
  pkgs,
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  pdfminer-six,
  pillow,
  pypdfium2,
}:

buildPythonPackage (finalAttrs: {
  pname = "pdfplumber";
  version = "0.11.11";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jsvine";
    repo = "pdfplumber";
    tag = "v${finalAttrs.version}";
    hash = "sha256-gjOIoXr/TdWnvh2uOGIWOpojtR8N4U8OD04CCduraNI=";
  };

  build-system = [ setuptools ];

  dependencies = [
    pdfminer-six
    pillow
    pypdfium2
  ];
  pythonRelaxDeps = [
    "pdfminer.six"
    "pillow"
    "pypdfium2"
  ];
  pythonImportsCheck = [ "pdfplumber" ];

  meta = {
    description = "Plumb a PDF for detailed information about each char, rectangle, line, et cetera — and easily extract text and tables";
    mainProgram = "pdfplumber";
    homepage = "https://github.com/jsvine/pdfplumber";
    license = lib.licenses.mit;
  };
})
