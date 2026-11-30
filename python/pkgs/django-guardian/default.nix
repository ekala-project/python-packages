{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  django-environ,
  django,
  pytest-django,
  pytest-xdist,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-guardian";
  version = "3.5.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-guardian";
    repo = "django-guardian";
    tag = finalAttrs.version;
    hash = "sha256-0LNBKprgeTIwb+PqiQwXCvESAYRZCxK9cYWmPCgvktk=";
  };

  build-system = [ setuptools ];

  dependencies = [ django ];
  pythonImportsCheck = [ "guardian" ];

  meta = {
    description = "Per object permissions for Django";
    homepage = "https://github.com/django-guardian/django-guardian";
    license = lib.licenses.bsd2;
  };
})
