{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  hatchling,
  hatch-fancy-pypi-readme,

  # dependencies
  aiohttp,
  aioitertools,
  botocore,
  python-dateutil,
  jmespath,
  multidict,
  urllib3,
  wrapt,

  # optional-dependencies
  awscli,
  boto3,
  httpx,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiobotocore";
  version = "3.10.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "aio-libs";
    repo = "aiobotocore";
    tag = finalAttrs.version;
    hash = "sha256-2gkSadlmFexPGRXCTkmHNabWVzh0QwCWVlUFVo49J0s=";
  };

  pythonRelaxDeps = [
    "botocore"
    "python-dateutil"
  ];

  build-system = [
    hatchling
    hatch-fancy-pypi-readme
  ];

  dependencies = [
    aiohttp
    aioitertools
    botocore
    python-dateutil
    jmespath
    multidict
    urllib3
    wrapt
  ];

  optional-dependencies = {
    awscli = [ awscli ];
    boto3 = [ boto3 ];
    httpx = [ httpx ];
  };

  # TODO: botocore version mismatch - _SERVICE_MAX_ATTEMPTS removed
  # pythonImportsCheck = [ "aiobotocore" ];

  meta = {
    description = "Python client for amazon services";
    homepage = "https://github.com/aio-libs/aiobotocore";
    license = lib.licenses.asl20;
  };
})
