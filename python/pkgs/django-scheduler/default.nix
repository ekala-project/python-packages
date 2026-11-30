{
  lib,
  buildPythonPackage,
  django,
  fetchPypi,
  icalendar,
  pytestCheckHook,
  pytest-django,
  python-dateutil,
  pytz,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-scheduler";
  version = "0.12.0";
  pyproject = true;

  src = fetchPypi {
    pname = "django_scheduler";
    inherit (finalAttrs) version;
    hash = "sha256-qcKAvU/Xl46oXEsmXRemkHAhO6mbdhkugKFDgFJZ0qE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    django
    icalendar
    python-dateutil
    pytz
  ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-django
  ];

  preCheck = ''
    export DJANGO_SETTINGS_MODULE=tests.settings
  '';

  disabledTests = lib.optionals (lib.versionAtLeast django.version "5.1") [
    # test_delete_event_authenticated_user - AssertionError: 302 != 200
    "test_delete_event_authenticated_user"
    "test_event_creation_authenticated_user"
  ];

  pythonImportsCheck = [ "schedule" ];

  meta = {
    description = "Calendar app for Django";
    homepage = "https://github.com/llazzaro/django-scheduler";
    license = lib.licenses.bsd3;
  };
})
