{
  lib,
  attrs,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  httpx,
  pydantic,
  pydantic-core,
  pydantic-settings,
  pyjwt,
  python-dateutil,
  rfc3339,
  tenacity,
  toml,
}:

buildPythonPackage (finalAttrs: {
  pname = "qcs-api-client";
  version = "0.29.0";
  pyproject = true;

  # No upstream git tag for this release; use the PyPI sdist.
  src = fetchPypi {
    pname = "qcs_api_client";
    inherit (finalAttrs) version;
    hash = "sha256-UwrRbPG3ewXlreGHUqS4XqnA1qL6Y7NrodD8sCElKgY=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'requires = ["uv_build>=0.12.7,<0.13"]' 'requires = ["hatchling"]' \
      --replace-fail 'build-backend = "uv_build"' 'build-backend = "hatchling.build"'
  '';

  pythonRelaxDeps = [
    "attrs"
    "python-dateutil"
  ];

  pythonRemoveDeps = [
    # Rust-based native extension not yet packaged in Nix
    "qcs-api-client-common"
  ];

  build-system = [ hatchling ];

  dependencies = [
    attrs
    httpx
    pydantic
    pydantic-core
    pydantic-settings
    pyjwt
    python-dateutil
    rfc3339
    tenacity
    toml
  ];

  # qcs_api_client.client requires qcs-api-client-common (Rust native extension)
  # which is not yet packaged, so skip import check
  pythonImportsCheck = [ ];

  meta = {
    description = "Python library for accessing the Rigetti QCS API";
    homepage = "https://qcs-api-client-python.readthedocs.io/";
    license = lib.licenses.asl20;
  };
})
