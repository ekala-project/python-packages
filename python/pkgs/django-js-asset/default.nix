{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  django,
  pytest-django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-js-asset";
  version = "5.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "matthiask";
    repo = "django-js-asset";
    tag = finalAttrs.version;
    hash = "sha256-nKl/G3gCNNH4njDTb6jR5gGKDvDVV/rpDY40JcLtSuU=";
  };

  build-system = [ hatchling ];

  dependencies = [ django ];

  pythonImportsCheck = [ "js_asset" ];
  meta = {
    description = "Script tag with additional attributes for django.forms.Media";
    homepage = "https://github.com/matthiask/django-js-asset";
    license = lib.licenses.bsd3;
  };
})
