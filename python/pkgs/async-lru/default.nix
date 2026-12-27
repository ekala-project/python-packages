{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "async-lru";
  version = "2.5.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "aio-libs";
    repo = "async-lru";
    tag = "v${finalAttrs.version}";
    hash = "sha256-BN1jINNHis3oI8Bp/JF+dMcpJNHePiQx2O1vtM+TJIQ=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "async_lru" ];

  meta = {
    description = "Simple lru cache for asyncio";
    homepage = "https://github.com/wikibusiness/async_lru";
    license = lib.licenses.mit;
  };
})
