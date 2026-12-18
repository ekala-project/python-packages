{
  lib,
  fetchPypi,
  buildPythonPackage,
  poetry-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "flexmock";
  version = "0.14.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-eHfh2otkiEnVIuenNXqIOuD6Ayy9ckjkCvwvJ6CsK/Q=";
  };

  build-system = [ poetry-core ];

  pythonImportsCheck = [ "flexmock" ];

  meta = {
    homepage = "https://flexmock.readthedocs.org";
    description = "Testing library that makes it easy to create mocks, stubs and fakes";
    license = lib.licenses.bsdOriginal;
  };
})
