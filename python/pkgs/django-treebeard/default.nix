{
  lib,
  buildPythonPackage,
  django,
  fetchFromGitHub,
  pytest-django,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-treebeard";
  version = "7.0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-treebeard";
    repo = "django-treebeard";
    tag = finalAttrs.version;
    hash = "sha256-7FdZ7U71srWa6JP2MWloH91OnrQ1y/z2ugfW+PyAJGc=";
  };

  build-system = [ setuptools ];

  dependencies = [ django ];
  pythonImportsCheck = [ "treebeard" ];

  meta = {
    description = "Efficient tree implementations for Django";
    homepage = "https://tabo.pe/projects/django-treebeard/";
    license = lib.licenses.asl20;
  };
})
