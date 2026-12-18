{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pika";
  version = "1.5.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-2lPQmmg7z4AuA91v4cyAfTMXRwTt0nrZRYkIt+6JwdU=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "pika" ];

  meta = {
    description = "Pure-Python implementation of the AMQP 0-9-1 protocol";
    homepage = "https://pika.readthedocs.org";
    license = lib.licenses.bsd3;
  };
})
