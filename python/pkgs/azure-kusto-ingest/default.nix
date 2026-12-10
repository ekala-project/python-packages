{
  lib,
  aiohttp,
  azure-kusto-data,
  azure-storage-blob,
  azure-storage-queue,
  buildPythonPackage,
  fetchFromGitHub,
  pandas,
  pytest-asyncio,
  pytest-xdist,
  responses,
  uv-build,
  tenacity,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-kusto-ingest";
  version = "6.0.6";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Azure";
    repo = "azure-kusto-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-5IZ5fPsS8irNs+nplWWcy84EvI4bX8raxODvb5L428k=";
  };

  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.8.9,<0.9.0" uv-build
  '';

  build-system = [ uv-build ];

  dependencies = [
    azure-kusto-data
    azure-storage-blob
    azure-storage-queue
    tenacity
  ];

  pythonRelaxDeps = [
    "azure-storage-blob"
    "azure-storage-queue"
  ];

  optional-dependencies = {
    pandas = [ pandas ];
  };
  meta = {
    description = "Module for Kusto Ingest";
    homepage = "https://github.com/Azure/azure-kusto-python/tree/master/azure-kusto-ingest";
    license = lib.licenses.mit;
  };
})
