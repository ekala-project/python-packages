{
  buildPythonPackage,
  django,
  fetchFromGitHub,
  lib,
  python-dateutil,
  pytest-django,
  pytestCheckHook,
  pytest-cov-stub,
  setuptools,
  setuptools-scm,
}:
buildPythonPackage (finalAttrs: {
  pname = "django-recurrence";
  version = "1.15.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-commons";
    repo = "django-recurrence";
    tag = finalAttrs.version;
    hash = "sha256-NSrk8joTEoY7rq82D7ZhwovdssGdNraDykayURFZ884=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    django
    python-dateutil
  ];

  pythonImportsCheck = [ "recurrence" ];

  nativeCheckInputs = [
    pytest-django
    pytest-cov-stub
    pytestCheckHook
  ];

  meta = {
    description = "Utility for working with recurring dates in Django";
    homepage = "https://github.com/django-commons/django-recurrence";
    license = lib.licenses.bsd3;
  };
})
