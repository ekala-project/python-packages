{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  setuptools-scm,
  django,
  python-dateutil,
  python,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-auditlog";
  version = "3.4.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-auditlog";
    tag = "v${finalAttrs.version}";
    hash = "sha256-DG3eXWjc6N6+tLm6jaD0Vuf5X3kBhBaHcYs4SyI+dy4=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    django
    python-dateutil
  ];

  postgresqlTestUserOptions = "LOGIN SUPERUSER";

  pythonImportsCheck = [ "auditlog" ];

  meta = {
    description = "Django app that keeps a log of changes made to an object";
    homepage = "https://github.com/jazzband/django-auditlog";
    downloadPage = "https://github.com/jazzband/django-auditlog";
    license = lib.licenses.mit;
  };
})
