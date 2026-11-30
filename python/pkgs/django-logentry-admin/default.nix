{
  lib,
  fetchFromGitHub,
  # build-system
  setuptools,
  buildPythonPackage,
  django,
  pytest,
  pytest-django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-logentry-admin";
  version = "1.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "yprez";
    repo = "django-logentry-admin";
    tag = "v${finalAttrs.version}";
    sha256 = "sha256-ixAtIonURbDKELVV9p6/fhbzz3X6e8zHhWfhqEz5GAU=";
  };

  build-system = [ setuptools ];

  nativeCheckInputs = [
    pytest
    pytest-django
  ];
  checkPhase = ''
    rm -r logentry_admin __init__.py
    pytest
  '';

  dependencies = [ django ];

  meta = {
    description = "Show all LogEntry objects in the Django admin site";
    homepage = "https://github.com/yprez/django-logentry-admin";
    license = lib.licenses.isc;
  };
})
