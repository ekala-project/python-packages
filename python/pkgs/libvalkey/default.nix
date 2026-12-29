{
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "libvalkey";
  version = "4.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "valkey-io";
    repo = "libvalkey-py";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-stIm8+RN/qO2NB9QQg4jw6zMvpwGwg9DN5VKIoRzbrg=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "libvalkey" ];
  meta = {
    description = "Python wrapper for libvalkey";
    homepage = "https://github.com/valkey-io/libvalkey-py";
    license = lib.licenses.mit;
  };
})
