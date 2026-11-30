{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
  cython,
  # dependencies
  certifi,
  urllib3,
  # optional-dependencies
  aiohttp,
  alembic,
  lz4,
  numpy,
  orjson,
  pandas,
  polars,
  pyarrow,
  sqlalchemy,
  tzlocal,
}:
buildPythonPackage (finalAttrs: {
  pname = "clickhouse-connect";
  version = "1.13.0";

  pyproject = true;

  src = fetchFromGitHub {
    repo = "clickhouse-connect";
    owner = "ClickHouse";
    tag = "v${finalAttrs.version}";
    hash = "sha256-D6A2kIF87DCgt21KNlyAqONa+bE+k4gsWcA8wqDtmHE=";
  };

  build-system = [
    setuptools
    cython
  ];

  # Fail the build instead of silently falling back to pure Python
  env.CLICKHOUSE_CONNECT_REQUIRE_C = "1";

  enableParallelBuilding = true;

  dependencies = [
    certifi
    urllib3
    # needed by the clickhouse_connect.driverc.npconv extension
    numpy
  ];

  optional-dependencies = {
    sqlalchemy = [ sqlalchemy ];
    sqlalchemy-async = [
      sqlalchemy
      aiohttp
    ]
    ++ sqlalchemy.optional-dependencies.asyncio or [ ];
    alembic = [
      sqlalchemy
      alembic
    ];
    numpy = [ numpy ];
    pandas = [ pandas ];
    polars = [ polars ];
    arrow = [ pyarrow ];
    orjson = [ orjson ];
    tzlocal = [ tzlocal ];
    async = [ aiohttp ];
    lz4 = [ lz4 ];
  };

  # Tests require a running ClickHouse instance or a reachable HTTP endpoint.
  pythonImportsCheck = [
    "clickhouse_connect"
    "clickhouse_connect.driverc.buffer"
    "clickhouse_connect.driverc.dataconv"
    "clickhouse_connect.driverc.npconv"
    "clickhouse_connect.driverc.sqlscan"
  ];

  meta = {
    description = "ClickHouse Database Core Driver for Python, Pandas, and Superset";
    homepage = "https://github.com/ClickHouse/clickhouse-connect";
    changelog = "https://github.com/ClickHouse/clickhouse-connect/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.asl20;
  };
})
