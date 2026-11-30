{
  buildPythonPackage,
  django,
  fetchFromGitHub,
  lib,
  hatchling,
}:
buildPythonPackage (finalAttrs: {
  pname = "django-dbbackup";
  version = "5.4.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Archmonger";
    repo = "django-dbbackup";
    tag = finalAttrs.version;
    hash = "sha256-ew98eIJqM6a3Jrciq00WRa5AZG/8lP7gCRowzzlBcD0=";
  };

  build-system = [ hatchling ];

  dependencies = [
    django
  ];

  meta = {
    description = "Management commands to help backup and restore your project database and media files";
    homepage = "https://github.com/Archmonger/django-dbbackup";
    license = lib.licenses.bsd3;
  };
})
