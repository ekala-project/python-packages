{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  django,
  psycopg,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-tenants";
  version = "4.1.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-tenants";
    repo = "django-tenants";
    tag = "v${finalAttrs.version}";
    hash = "sha256-nlHFLoytIXJbrN9x4Rkf+/XusTMY9AdpdbhjN0tPwLA=";
  };

  build-system = [ setuptools ];

  dependencies = [
    django
    psycopg
  ];

  pythonImportsCheck = [ "django_tenants" ];

  meta = {
    description = "Django tenants using PostgreSQL Schemas";
    homepage = "https://github.com/django-tenants/django-tenants";
    license = lib.licenses.mit;
  };
})
