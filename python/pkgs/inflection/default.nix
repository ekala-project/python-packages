{
  lib,
  fetchPypi,
  # build-system
  setuptools,
  buildPythonPackage,
}:

buildPythonPackage (finalAttrs: {
  pname = "inflection";
  version = "0.6.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    sha256 = "sha256-iuX5O7D8fFKvrRmI83MLPYxWzenbwW7/zZuHQxDj/dM=";
  };

  build-system = [ setuptools ];

  meta = {
    homepage = "https://github.com/jpvanhal/inflection";
    description = "Port of Ruby on Rails inflector to Python";
    license = lib.licenses.mit;
  };
})
