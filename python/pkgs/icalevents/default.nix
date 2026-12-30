{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytestCheckHook,
  poetry-core,
  icalendar,
  pook,
  python-dateutil,
  pytz,
  urllib3,
}:

buildPythonPackage (finalAttrs: {
  pname = "icalevents";
  version = "0.3.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "icalevents";
    tag = finalAttrs.version;
    hash = "sha256-uqIz2B/T7FnlwtQaCKSsDH9SqetTY8BBg8D6LO55MhY=";
  };

  build-system = [
    poetry-core
  ];

  pythonRelaxDeps = [ "python-dateutil" ];

  dependencies = [
    icalendar
    python-dateutil
    pytz
    urllib3
  ];

  nativeCheckInputs = [
    pook
    pytestCheckHook
  ];

  disabledTests = [
    # Makes HTTP calls
    "test_events_url"
    "test_events_async_url"
  ];

  pythonImportsCheck = [ "icalevents" ];

  meta = {
    description = "Python module for iCal URL/file parsing and querying";
    homepage = "https://github.com/jazzband/icalevents";
    license = lib.licenses.mit;
  };
})
