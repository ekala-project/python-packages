{
  lib,
  buildPythonPackage,
  fetchPypi,
  uv-build,
  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "numpy-typing-compat";
  version = "20261209.2.6";
  pyproject = true;

  src = fetchPypi {
    pname = "numpy_typing_compat";
    inherit (finalAttrs) version;
    hash = "sha256-FXVDFsWG/2Z50C8M6eJGOqarz1+YgghKj+INWy9cps4=";
  };

  # the uv_build in the package set is older than the pinned >=0.13
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"uv_build>=0.13"' '"uv_build"'
  '';

  build-system = [
    uv-build
  ];

  dependencies = [
    numpy
  ];

  pythonImportsCheck = [
    "numpy_typing_compat"
  ];

  meta = {
    description = "Static typing compatibility layer for older versions of NumPy";
    homepage = "https://pypi.org/project/numpy-typing-compat/";
    license = lib.licenses.bsd3;
  };
})
