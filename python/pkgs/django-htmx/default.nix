{
  lib,
  asgiref,
  buildPythonPackage,
  django,
  fetchFromGitHub,
  pytest-django,
  pytestCheckHook,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-htmx";
  version = "1.29.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "adamchainz";
    repo = "django-htmx";
    tag = finalAttrs.version;
    hash = "sha256-cyb1y3HhGoF1ZwWO7g8f7X/BXmop7Wd8/0EBNLFCbt4=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"uv-build>=0.12.1,<0.13"' '"uv-build"'
  '';

  build-system = [ uv-build ];

  buildInputs = [ django ];

  dependencies = [ asgiref ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-django
  ];

  pythonImportsCheck = [ "django_htmx" ];

  meta = {
    description = "Extensions for using Django with htmx";
    homepage = "https://github.com/adamchainz/django-htmx";
    license = lib.licenses.mit;
  };
})
