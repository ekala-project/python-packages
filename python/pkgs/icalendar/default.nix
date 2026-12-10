{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatch-vcs,
  hatchling,
  python-dateutil,
  tzdata,
}:

buildPythonPackage (finalAttrs: {
  pname = "icalendar";
  version = "7.3.3";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-gWp0NgrWeck9LB2wCkTTDO9JD0w9jWLk0OQL1dHNUII=";
  };

  build-system = [
    hatch-vcs
    hatchling
  ];

  dependencies = [
    python-dateutil
    tzdata
  ];

  pythonImportsCheck = [ "icalendar" ];

  meta = {
    homepage = "https://github.com/collective/icalendar";
    description = "Parser/generator of iCalendar files";
    license = lib.licenses.bsd2;
  };
})
