{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  flit-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "marshmallow";
  version = "4.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "marshmallow-code";
    repo = "marshmallow";
    tag = finalAttrs.version;
    hash = "sha256-kIAvpc0ZI4BDNmaBuSLWqzdCC/oYj39pMB4iAxlI3do=";
  };

  # Upstream requires flit_core>=4,<5 but uses no flit 4 features
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'flit_core>=4,<5' 'flit_core>=3.12'
  '';

  build-system = [ flit-core ];

  disabledTests = lib.optionals stdenv.hostPlatform.isx86_32 [
    # Raises a slightly different error than upstream expects: 'Timestamp is too large' instead of 'out of range'
    "test_from_timestamp_with_overflow_value"
  ];

  pythonImportsCheck = [ "marshmallow" ];

  meta = {
    description = "Library for converting complex objects to and from simple Python datatypes";
    homepage = "https://github.com/marshmallow-code/marshmallow";
    license = lib.licenses.mit;
  };
})
