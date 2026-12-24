{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  hatchling,

  # dependencies
  cryptography,
  googleapis-common-protos,
  grpcio,
  protobuf,

  # optional-dependencies
  click,

  # tests
  pytest-asyncio,
  pytest-dotenv,
}:

buildPythonPackage (finalAttrs: {
  pname = "cwsandbox";
  version = "1.30.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "coreweave";
    repo = "cwsandbox-client";
    tag = "v${finalAttrs.version}";
    hash = "sha256-JR2exr3TF5Fp09SzhDx+45tmtsDIbES085AiD+U0AX0=";
  };

  build-system = [
    hatchling
  ];

  pythonRelaxDeps = [
    "protobuf"
  ];
  dependencies = [
    cryptography
    googleapis-common-protos
    grpcio
    protobuf
  ];

  optional-dependencies = {
    cli = [
      click
    ];
  };

  pythonImportsCheck = [ "cwsandbox" ];
  meta = {
    description = "Python client library for CoreWeave Sandbox";
    homepage = "https://github.com/coreweave/cwsandbox-client";
    license = with lib.licenses; [
      asl20
      bsd3
    ];
  };
})
