{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  setuptools,
  setuptools-scm,
  asgiref,
  django,
  django-ipware,
  pytest-cov-stub,
  pytest-django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-axes";
  version = "9.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-axes";
    tag = finalAttrs.version;
    hash = "sha256-nD9JSSkW1LdL+8VywC6qUQwaLahu36/RW0YGDcxvDXQ=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools>=84.2.1"' '"setuptools"'
  '';

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    asgiref
    django
  ];
  env.DJANGO_SETTINGS_MODULE = "tests.settings";

  pythonImportsCheck = [ "axes" ];

  meta = {
    description = "Keep track of failed login attempts in Django-powered sites";
    homepage = "https://github.com/jazzband/django-axes";
    license = lib.licenses.mit;
  };
})
