{
  lib,
  buildPythonPackage,
  environs,
  fetchFromGitHub,
  httpx2,
  setuptools,
  pytest-asyncio,
  pytest-cov-stub,
  pytest-mock,
  pytest-vcr,
  pytestCheckHook,
  tornado,
}:

buildPythonPackage (finalAttrs: {
  pname = "deezer-python";
  version = "8.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "browniebroke";
    repo = "deezer-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Hintj7AB/Wr29Whn1R2Vskjzv5eiWjW5b9G9fZwbyIY=";
  };

  build-system = [ setuptools ];

  dependencies = [ httpx2 ];

  nativeCheckInputs = [
    environs
    pytest-asyncio
    pytest-cov-stub
    pytest-mock
    pytest-vcr
    pytestCheckHook
    tornado
  ];

  pythonImportsCheck = [ "deezer" ];

  disabledTests = [
    # JSONDecodeError issue
    "test_get_user_flow"
    "test_with_language_header"
  ];

  meta = {
    description = "Python wrapper around the Deezer API";
    homepage = "https://github.com/browniebroke/deezer-python";
    license = lib.licenses.mit;
  };
})
