{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,

  # dependencies
  filelock,
  httpx,
  huggingface-hub,
  importlib-metadata,
  numpy,
  pillow,
  regex,
  requests,
  safetensors,

  # optional dependencies
  flax,
  jax,
  jaxlib,
  jinja2,
  protobuf,
}:

buildPythonPackage (finalAttrs: {
  pname = "diffusers";
  version = "0.43.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "huggingface";
    repo = "diffusers";
    tag = "v${finalAttrs.version}";
    hash = "sha256-T2z00R1JEFa2y9f90DbXUqoCyh0YhqMHHuNNC2EX/oM=";
  };

  # huggingface-hub < 1.32 doesn't re-export httpx from huggingface_hub.utils
  postPatch = ''
    substituteInPlace src/diffusers/utils/hub_utils.py src/diffusers/pipelines/pipeline_utils.py \
      --replace-fail "    httpx," ""
    sed -i '1i import httpx' src/diffusers/utils/hub_utils.py src/diffusers/pipelines/pipeline_utils.py
    substituteInPlace src/diffusers/commands/skills.py \
      --replace-fail "from huggingface_hub.utils import httpx" "import httpx"
    substituteInPlace src/diffusers/commands/run.py \
      --replace-fail "from huggingface_hub.utils import httpx, send_telemetry" "import httpx; from huggingface_hub.utils import send_telemetry"
  '';

  build-system = [ setuptools ];

  pythonRelaxDeps = [
    "huggingface-hub"
    "safetensors"
  ];

  dependencies = [
    filelock
    httpx
    huggingface-hub
    importlib-metadata
    numpy
    pillow
    regex
    requests
    safetensors
  ];

  optional-dependencies = {
    flax = [
      flax
      jax
      jaxlib
    ];
    training = [
      jinja2
      protobuf
    ];
  };

  pythonImportsCheck = [ "diffusers" ];

  meta = {
    description = "State-of-the-art diffusion models for image and audio generation in PyTorch";
    mainProgram = "diffusers-cli";
    homepage = "https://github.com/huggingface/diffusers";
    license = lib.licenses.asl20;
  };
})
