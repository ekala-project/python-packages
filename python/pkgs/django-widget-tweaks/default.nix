{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools-scm,
  django,
  python,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-widget-tweaks";
  version = "1.6.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-widget-tweaks";
    tag = finalAttrs.version;
    hash = "sha256-lPWUSnp33KUFtmKDA4NucZw+DotUcZMa7V63krhyRBA=";
  };

  build-system = [ setuptools-scm ];

  dependencies = [ django ];

  checkPhase = ''
    ${python.interpreter} -m django test --settings=tests.settings
  '';

  meta = {
    description = "Tweak the form field rendering in templates, not in python-level form definitions";
    homepage = "https://github.com/jazzband/django-widget-tweaks";
    license = lib.licenses.mit;
  };
})
