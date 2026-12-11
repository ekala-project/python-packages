{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  webtest,
  pyramid,
  mako,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyramid-mako";
  version = "1.2";
  pyproject = true;

  src = fetchPypi {
    pname = "pyramid_mako";
    inherit (finalAttrs) version;
    sha256 = "sha256-6cjaVaIjXQrNhcSTAbHJ3d4iXQv1Ovz4gKCNhEEl7B4=";
  };

  build-system = [ setuptools ];

  buildInputs = [ webtest ];
  dependencies = [
    pyramid
    mako
  ];

  meta = {
    homepage = "https://github.com/Pylons/pyramid_mako";
    description = "Mako template bindings for the Pyramid web framework";
    license = lib.licenses.bsd0;
  };
})
