{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  django,
  dj-database-url,
  inflection,
  pydantic,
  pytestCheckHook,
  pytest-django,
  djangorestframework,
  pyyaml,
  syrupy,
  typing-extensions,
  uritemplate,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-pydantic-field";
  version = "0.6.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "surenkov";
    repo = "django-pydantic-field";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ehIRHuH9Gu2/bALjk9KZXH67xOxwb6o08ZXUvZhMBew=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.13.6,<0.14.0" uv_build
  '';

  build-system = [ uv-build ];

  dependencies = [
    django
    pydantic
    typing-extensions
  ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-django
    djangorestframework
    dj-database-url
    inflection
    pyyaml
    syrupy
    uritemplate
  ];

  preCheck = ''
    export DJANGO_SETTINGS_MODULE=tests.settings.django_test_settings
  '';

  meta = {
    description = "Django JSONField with Pydantic models as a Schema";
    homepage = "https://github.com/surenkov/django-pydantic-field";
    license = lib.licenses.mit;
  };
})
