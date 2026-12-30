{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pathtools";
  version = "0.1.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-fDXFQho5u4LlgBj+vZDjtuXbNMVEOqr3QrPzPUZV8cA=";
  };

  # imp and SourceFileLoader.load_module are gone in Python 3.15
  postPatch = ''
    sed -i "/^version = imp.load_source/,+1d" setup.py
    substituteInPlace setup.py \
      --replace-fail "import imp" "" \
      --replace-fail "version=version.VERSION_STRING" "version='${finalAttrs.version}'"
  '';

  build-system = [ setuptools ];

  pythonImportsCheck = [ "pathtools" ];

  meta = {
    homepage = "https://github.com/gorakhargosh/pathtools";
    description = "Pattern matching and various utilities for file systems paths";
    license = lib.licenses.mit;
  };
})
