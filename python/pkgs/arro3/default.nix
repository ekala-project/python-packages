{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
}:
let
  version = "0.12.0";

  src = fetchFromGitHub {
    owner = "kylebarron";
    repo = "arro3";
    tag = "pyo3-arrow-v${version}";
    hash = "sha256-XkXy5sxgZxw5DQYDaiNHX/tVoeIwfFrX8z7e+ZMU0p8=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit version src;
    pname = "arro3-vendor";
    hash = "sha256-XR7dwbq2VB5ayVydhfFX3ZrM41rkuErFAXq+VQBh9D8=";
  };

  commonMeta = {
    homepage = "https://github.com/kylebarron/arro3";
    license = lib.licenses.asl20;
  };

  buildArro3Package =
    {
      pname,
      subdir,
      description,
      pythonImportsCheck,
      dependencies ? [ ],
    }:
    buildPythonPackage {
      inherit
        pname
        version
        src
        cargoDeps
        dependencies
        pythonImportsCheck
        ;
      pyproject = true;

      sourceRoot = "${src.name}/${subdir}";
      cargoRoot = "..";

      nativeBuildInputs = with rustPlatform; [
        cargoSetupHook
        maturinBuildHook
      ];

      env = {
        CARGO_TARGET_DIR = "./target";
        # PyO3 0.25 does not yet support Python 3.15
        PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
      };

      meta = commonMeta // {
        inherit description;
      };
    };

  arro3-core = buildArro3Package {
    pname = "arro3-core";
    subdir = "arro3-core";
    description = "Core library for representing Arrow data in Python";
    pythonImportsCheck = [ "arro3.core" ];
  };

  arro3-compute = buildArro3Package {
    pname = "arro3-compute";
    subdir = "arro3-compute";
    description = "Rust-based compute kernels for Arrow in Python";
    pythonImportsCheck = [ "arro3.compute" ];
    dependencies = [ arro3-core ];
  };

  arro3-io = buildArro3Package {
    pname = "arro3-io";
    subdir = "arro3-io";
    description = "Rust-based readers and writers for Arrow in Python";
    pythonImportsCheck = [ "arro3.io" ];
    dependencies = [ arro3-core ];
  };
in
{
  inherit arro3-core arro3-io arro3-compute;
}
