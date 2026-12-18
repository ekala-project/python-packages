{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "humanfriendly";
  version = "10.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    sha256 = "sha256-07snA4z/JceOZM8Js81VvHAW8w+OJV0RAizFiDrxd4Q=";
  };

  build-system = [ setuptools ];

  meta = {
    description = "Human friendly output for text interfaces using Python";
    mainProgram = "humanfriendly";
    homepage = "https://humanfriendly.readthedocs.io/";
    license = lib.licenses.mit;
  };
})
