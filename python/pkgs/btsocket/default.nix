{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "btsocket";
  version = "0.3.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ukBaz";
    repo = "python-btsocket";
    tag = "v${finalAttrs.version}";
    hash = "sha256-3SZxpOOKuNoQBtDUXVjpnSugLuZLLtGVc8djH2ktjvI=";
  };

  build-system = [ setuptools ];
  pythonImportsCheck = [ "btsocket" ];

  meta = {
    description = "Library to interact with the Bluez Bluetooth Management API";
    homepage = "https://github.com/ukBaz/python-btsocket";
    license = lib.licenses.mit;
  };
})
