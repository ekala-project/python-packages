{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatch-fancy-pypi-readme,
  hatch-vcs,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "pem";
  version = "26.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "hynek";
    repo = "pem";
    tag = finalAttrs.version;
    hash = "sha256-SdTfiRVmW2eVwiBdK5/fngws5AyWR2sTuRx7Xxy8Ba0=";
  };

  nativeBuildInputs = [
    hatchling
    hatch-fancy-pypi-readme
    hatch-vcs
  ];

  pythonImportsCheck = [ "pem" ];

  meta = {
    description = "Easy PEM file parsing in Python";
    homepage = "https://pem.readthedocs.io/";
    license = lib.licenses.mit;
  };
})
