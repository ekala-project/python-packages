{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  cargo,
  rustPlatform,
  rustc,

  # dependencies
  msgpack,

  # testing
  pydantic,
  python-dateutil,
  pytz,
}:

buildPythonPackage (finalAttrs: {
  pname = "ormsgpack";
  version = "1.13.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "aviramha";
    repo = "ormsgpack";
    tag = finalAttrs.version;
    hash = "sha256-b/JsPiG94FSlJuKhMKW/+DeOBKb3dFyB8c5UZH4uSBg=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) src;
    hash = "sha256-1FPhAi/ZdmkSzt3zTchLE7tCAgQa4rM47OhmlGrWRNE=";
  };

  build-system = [
    cargo
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
    rustc
  ];

  # requires nightly features (feature(portable_simd))
  env.RUSTC_BOOTSTRAP = true;

  dependencies = [
    msgpack
  ];
  pythonImportsCheck = [
    "ormsgpack"
  ];

  meta = {
    description = "Fast msgpack serialization library for Python derived from orjson";
    homepage = "https://github.com/aviramha/ormsgpack";
    license = with lib.licenses; [
      asl20
      mit
    ];
  };
})
