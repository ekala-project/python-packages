{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  django,
  setuptools,
  setuptools-scm,
  django-classy-tags,
  django-formtools,
  django-treebeard,
  django-sekizai,
  djangocms-admin-style,
  django-cms,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-cms";
  version = "5.1.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-cms";
    repo = "django-cms";
    tag = finalAttrs.version;
    hash = "sha256-CIP1tlo4dtbWiBYbw6PYCTGwC0s2kPp9XZSv9jCg/pA=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonRelaxDeps = [ "django-treebeard" ];

  dependencies = [
    django
    django-classy-tags
    django-formtools
    django-treebeard
    django-sekizai
    djangocms-admin-style
  ];

  # which depends on this package.
  # To avoid infinite recursion, we only enable tests when building passthru.tests.
  pythonImportsCheck = [ "cms" ];

  meta = {
    description = "Lean enterprise content management powered by Django";
    homepage = "https://django-cms.org";
    license = lib.licenses.bsd3;
  };
})
