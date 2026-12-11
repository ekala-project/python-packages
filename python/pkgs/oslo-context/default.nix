{
  lib,
  buildPythonPackage,
  fetchPypi,
  pbr,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "oslo-context";
  version = "6.6.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) version;
    pname = "oslo_context";
    hash = "sha256-Vih0aa11gZqb7d/OF7xCUP7j8OlJhC+e5FpwcYzDFV8=";
  };

  postPatch = ''
    # only a small portion of the listed packages are actually needed for running the tests
    # so instead of removing them one by one remove everything
    rm test-requirements.txt
  '';

  build-system = [ setuptools ];

  dependencies = [
    pbr
    typing-extensions
  ];

  meta = {
    description = "Oslo Context library";
    homepage = "https://github.com/openstack/oslo.context";
    license = lib.licenses.asl20;
  };
})
