{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "css-parser";
  version = "1.1.2";
  pyproject = true;

  src = fetchPypi {
    pname = "css_parser";
    inherit (finalAttrs) version;
    hash = "sha256-UUEMmWnBESh6IAn5SGoSCHJRlLJ9d7qcMiSg8cog0vU=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "css_parser" ];

  meta = {
    homepage = "https://github.com/ebook-utils/css-parser";
    description = "CSS Cascading Style Sheets library for Python";
    license = lib.licenses.lgpl3Plus;
  };
})
