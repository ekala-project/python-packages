{
  lib,
  buildPythonPackage,
  fetchPypi,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "janus";
  version = "2.1.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-2mGXhwqMY0/tkWmLX9lyXDO4PLaTuqvyZDINd3PlNlk=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.13.8,<0.14" uv_build
  '';

  build-system = [ uv-build ];

  pythonImportsCheck = [ "janus" ];

  meta = {
    description = "Mixed sync-async queue";
    homepage = "https://github.com/aio-libs/janus";
    license = lib.licenses.asl20;
  };
})
