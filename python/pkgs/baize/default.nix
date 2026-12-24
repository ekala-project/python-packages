{
  buildPythonPackage,
  fetchFromGitHub,
  httpx,
  lib,
  pdm-backend,
  pytest-asyncio,
  setuptools,
  starlette,
}:

buildPythonPackage (finalAttrs: {
  pname = "baize";
  version = "0.24.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "abersheeran";
    repo = "baize";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7K94mrU/OrQOF0UOTeuOUmIDo7k6lzNXT6pEV4EV8w4=";
  };

  build-system = [
    pdm-backend
    setuptools
  ];

  pythonImportsCheck = [ "baize" ];
  meta = {
    description = "Powerful and exquisite WSGI/ASGI framework/toolkit";
    homepage = "https://github.com/abersheeran/baize";
    license = lib.licenses.asl20;
  };
})
