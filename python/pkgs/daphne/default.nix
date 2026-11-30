{
  lib,
  asgiref,
  autobahn,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  twisted,
}:

buildPythonPackage (finalAttrs: {
  pname = "daphne";
  version = "4.2.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django";
    repo = "daphne";
    tag = finalAttrs.version;
    hash = "sha256-xdHvJZ+JfVYBpSvZ83mCgLSYgiIxZUS0Yx6Kg706aN4=";
  };

  build-system = [ setuptools ];

  dependencies = [
    asgiref
    autobahn
    twisted
  ]
  ++ twisted.optional-dependencies.tls;

  pythonImportsCheck = [ "daphne" ];

  meta = {
    description = "Django ASGI (HTTP/WebSocket) server";
    homepage = "https://github.com/django/daphne";
    license = lib.licenses.bsd3;
    mainProgram = "daphne";
  };
})
