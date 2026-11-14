{
  lib,
  config,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  meson-python,
}:

buildPythonPackage (finalAttrs: {
  pname = "array-api-compat";
  version = "1.16";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "data-apis";
    repo = "array-api-compat";
    tag = finalAttrs.version;
    hash = "sha256-NV67lojrDtI0KWGyUCFnH//kEtf7pUMWTxcOT9op8qg=";
  };

  build-system = [
    meson-python
  ];

  pythonImportsCheck = [ "array_api_compat" ];

  meta = {
    description = "Compatibility layer for NumPy to support the Python array API";
    homepage = "https://data-apis.org/array-api-compat";
    license = lib.licenses.mit;
  };
})
