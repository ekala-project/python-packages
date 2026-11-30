{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
  pkgs,

  # dependencies
  cloudpickle,
  pyarrow,
  typing-extensions,
}:

let
  protobuf-c = pkgs.protobuf;
in
buildPythonPackage (finalAttrs: {
  pname = "datafusion";
  version = "55.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    name = "datafusion-source";
    owner = "apache";
    repo = "datafusion-python";
    tag = finalAttrs.version;
    fetchSubmodules = true;
    hash = "sha256-IMCMdqOrenmHA06V2Cb/wuQw95Vg+5ozGrG96lxkTuc=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname src version;
    hash = "sha256-l1c/drkxnFjYc3PztSP62rTcTM3EH1rDcxaR7nSVkmI=";
  };

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
    protobuf-c
  ];

  buildInputs = [
    protobuf-c
  ];

  dependencies = [
    cloudpickle
    pyarrow
    typing-extensions
  ];

  pythonImportsCheck = [
    "datafusion"
    "datafusion._internal"
  ];

  meta = {
    description = "Extensible query execution framework";
    homepage = "https://arrow.apache.org/datafusion/";
    license = lib.licenses.asl20;
  };
})
