{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-cov-stub,
  pytestCheckHook,
  pillow,
  numpy,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "blurhash";
  version = "1.1.5-pub-2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "halcy";
    repo = "blurhash-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-bORzsgM7H57TONwP2vhCxcDrlYzfPBigevzYxAOZJdY=";
  };

  build-system = [ setuptools ];

  nativeCheckInputs = [
    pytest-cov-stub
    pytestCheckHook
    pillow
    numpy
  ];

  pythonImportsCheck = [ "blurhash" ];

  meta = {
    description = "Pure-Python implementation of the blurhash algorithm";
    homepage = "https://github.com/halcy/blurhash-python";
    license = lib.licenses.mit;
  };
})
