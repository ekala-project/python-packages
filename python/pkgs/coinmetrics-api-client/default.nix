{
  lib,
  buildPythonPackage,
  fetchPypi,
  numpy,
  openapi-spec-validator,
  orjson,
  pandas,
  poetry-core,
  polars,
  prance,
  pyarrow,
  pytest-mock,
  pytestCheckHook,
  python-dateutil,
  pyyaml,
  requests,
  tqdm,
  typer,
  websocket-client,
}:

buildPythonPackage (finalAttrs: {
  pname = "coinmetrics-api-client";
  version = "2026.12.4.15";
  pyproject = true;

  __darwinAllowLocalNetworking = true;

  src = fetchPypi {
    inherit (finalAttrs) version;
    pname = "coinmetrics_api_client";
    hash = "sha256-H6jWuUsyi+yBhmCPW635V60sRSNVtw0Emz1GonEgZsc=";
  };

  pythonRelaxDeps = [
    "python-dateutil"
    "pandas"
    "typer"
    "websocket-client"
  ];

  build-system = [
    openapi-spec-validator
    poetry-core
    prance
  ];

  dependencies = [
    numpy
    orjson
    pandas
    polars
    prance
    pyarrow
    python-dateutil
    pyyaml
    requests
    typer
    tqdm
    websocket-client
  ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-mock
  ];

  pythonImportsCheck = [ "coinmetrics.api_client" ];

  meta = {
    description = "Coin Metrics API v4 client library";
    homepage = "https://coinmetrics.github.io/api-client-python/site/index.html";
    license = lib.licenses.mit;
    mainProgram = "coinmetrics";
  };
})
