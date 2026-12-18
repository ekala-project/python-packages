{
  lib,
  buildPythonPackage,
  fetchPypi,
  # Python Inputs
  setuptools,
  ipywidgets,
}:

buildPythonPackage (finalAttrs: {
  pname = "ipyvue";
  version = "3.2.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-60aGjcFRc/VgbhQFiGYTXnB1mewzhPw9GH4lHiDqy5g=";
  };

  # The sdist ships the prebuilt labextension; jupyter-builder is only needed
  # to rebuild the JS assets from a git checkout.
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "\"jupyter-builder>=1.0.0; python_version >= '3.10'\"," ""
  '';

  build-system = [ setuptools ];

  dependencies = [ ipywidgets ];

  pythonImportsCheck = [ "ipyvue" ];

  meta = {
    description = "Jupyter widgets base for Vue libraries";
    homepage = "https://github.com/widgetti/ipyvue";
    license = lib.licenses.mit;
  };
})
