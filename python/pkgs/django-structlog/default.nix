{
  lib,
  asgiref,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  django,
  django-extensions,
  django-ipware,
  structlog,
  celery,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-structlog";
  version = "11.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jrobichaud";
    repo = "django-structlog";
    tag = finalAttrs.version;
    hash = "sha256-8shICYmgl1u0dHNjK09QMxuwCJiS1zBKbcQtRB73gdw=";
  };

  build-system = [ setuptools ];

  dependencies = [
    asgiref
    django
    structlog
    django-ipware
  ];

  optional-dependencies = {
    celery = [ celery ];
    commands = [ django-extensions ];
  };

  pythonImportsCheck = [
    "django_structlog"
  ];

  meta = {
    description = "Structured Logging for Django";
    homepage = "https://github.com/jrobichaud/django-structlog";
    license = lib.licenses.mit;
  };
})
