{
  lib,
  buildPythonPackage,
  fetchFromGitLab,
  pytestCheckHook,
  python-dateutil,
  pytz,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "crontab";
  version = "3.4.0";
  pyproject = true;

  src = fetchFromGitLab {
    owner = "doctormo";
    repo = "python-crontab";
    tag = "v${finalAttrs.version}";
    hash = "sha256-MVQNZDCEsX8cjDQQviTfwOarul8+CkdCvWfJMc5Sbq0=";
  };

  build-system = [ setuptools ];

  nativeCheckInputs = [
    pytestCheckHook
    python-dateutil
    pytz
  ];

  pythonImportsCheck = [ "crontab" ];

  meta = {
    description = "Parse and use crontab schedules in Python";
    homepage = "https://gitlab.com/doctormo/python-crontab/";
    license = lib.licenses.lgpl21Only;
  };
})
