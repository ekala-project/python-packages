{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  uv-build,

  # dependencies
  azure-core,
  azure-identity,
  certifi,
  cryptography,
  ijson,
  msal,
  python-dateutil,
  requests,
  urllib3,

  # optional-dependencies

  # tests
  # aio:
  aiohttp,
  asgiref,
  # pandas:
  pandas,

  # tests
  aioresponses,
  pytest-asyncio,
  pytest-xdist,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-kusto-data";
  version = "7.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Azure";
    repo = "azure-kusto-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-jvX1ViOWH89LgYrsie8HpDVRzfruff6Xx8fEF4AsT2Y=";
  };

  sourceRoot = "${finalAttrs.src.name}/azure-kusto-data";

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.8.9,<0.9.0" uv_build
  '';

  build-system = [ uv-build ];

  pythonRelaxDeps = [
    "ijson"
    "urllib3"
  ];
  dependencies = [
    azure-core
    azure-identity
    certifi
    cryptography
    ijson
    msal
    python-dateutil
    requests
    urllib3
  ];

  optional-dependencies = {
    aio = [
      aiohttp
      asgiref
    ];
    pandas = [ pandas ];
  };
  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Kusto Data Client";
    homepage = "https://github.com/Azure/azure-kusto-python/tree/master/azure-kusto-data";
    license = lib.licenses.mit;
  };
})
