{
  lib,
  buildPythonPackage,
  fetchPypi,
  baize,
  httpx,
  pdm-backend,
  pytest-asyncio,
  starlette,
}:

buildPythonPackage (finalAttrs: {
  pname = "a2wsgi";
  version = "1.10.11";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-oOmmPYEgE4za9jVIpstOpHfYK9gDejfr9/aUSPWUZlM=";
  };

  build-system = [ pdm-backend ];

  dependencies = [
    starlette
    baize
  ];
  meta = {
    description = "Convert WSGI app to ASGI app or ASGI app to WSGI app";
    homepage = "https://github.com/abersheeran/a2wsgi";
    license = lib.licenses.asl20;
  };
})
