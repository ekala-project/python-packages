{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  python-dateutil,
  pytz,
  regex,
  tzlocal,
  hijridate,
  convertdate,
  numpy,
  langdetect,
}:

buildPythonPackage (finalAttrs: {
  pname = "dateparser";
  version = "1.5.1";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "scrapinghub";
    repo = "dateparser";
    tag = "v${finalAttrs.version}";
    hash = "sha256-X4EeCcarbzmX5POWTIDUkmVsBQW4JBrZeJVrwWShc1Y=";
  };

  build-system = [ setuptools ];

  dependencies = [
    python-dateutil
    pytz
    regex
    tzlocal
  ];

  optional-dependencies = {
    calendars = [
      hijridate
      convertdate
    ];
    langdetect = [ langdetect ];
  };
  pythonImportsCheck = [ "dateparser" ];

  meta = {
    description = "Date parsing library designed to parse dates from HTML pages";
    homepage = "https://github.com/scrapinghub/dateparser";
    license = lib.licenses.bsd3;
    mainProgram = "dateparser-download";
  };
})
