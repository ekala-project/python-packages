{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "billiard";
  version = "4.3.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "celery";
    repo = "billiard";
    tag = "v${finalAttrs.version}";
    hash = "sha256-J92LcZvg6rqw+s1Ph5W6Y1/W4VBiyr0EIqgXknMEcsQ=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "billiard" ];

  meta = {
    description = "Python multiprocessing fork with improvements and bugfixes";
    homepage = "https://github.com/celery/billiard";
    license = lib.licenses.bsd3;
  };
})
