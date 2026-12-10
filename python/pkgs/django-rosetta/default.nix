{
  lib,
  buildPythonPackage,
  django,
  fetchFromGitHub,
  polib,
  requests,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-rosetta";
  version = "0.10.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mbi";
    repo = "django-rosetta";
    tag = "v${finalAttrs.version}";
    hash = "sha256-kR3nwrNYOTbQmyemYU3GMYNBYuqPaJ3ZyxdNo8I8fOM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    django
    polib
    requests
  ];

  # require internet connection

  pythonImportsCheck = [ "rosetta" ];

  meta = {
    description = "Rosetta is a Django application that facilitates the translation process of your Django projects";
    homepage = "https://github.com/mbi/django-rosetta";
    license = lib.licenses.mit;
  };
})
