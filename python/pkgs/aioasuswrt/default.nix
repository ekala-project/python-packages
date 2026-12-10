{
  lib,
  asyncssh,
  bcrypt,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-cov-stub,
  pytest-asyncio,
  pytest-mock,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aioasuswrt";
  version = "2.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "kennedyshead";
    repo = "aioasuswrt";
    tag = "v${finalAttrs.version}";
    hash = "sha256-vMeVkAx5d/ro/wHvDaAVxZMPmnMYItZZzJnyHsUcXFM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    asyncssh
    bcrypt
  ];

  nativeCheckInputs = [
    pytest-asyncio
    pytest-cov-stub
    pytest-mock
    pytestCheckHook
  ];

  pythonImportsCheck = [ "aioasuswrt" ];

  meta = {
    description = "Python module for Asuswrt";
    homepage = "https://github.com/kennedyshead/aioasuswrt";
    license = lib.licenses.mit;
  };
})
