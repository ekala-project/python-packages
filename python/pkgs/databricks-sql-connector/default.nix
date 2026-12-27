{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  alembic,
  lz4,
  numpy,
  oauthlib,
  openpyxl,
  pandas,
  poetry-core,
  pyarrow,
  pybreaker,
  pyjwt,
  python-dateutil,
  sqlalchemy,
  thrift,
  requests,
  urllib3,
}:

buildPythonPackage (finalAttrs: {
  pname = "databricks-sql-connector";
  version = "4.11.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "databricks";
    repo = "databricks-sql-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-gsug11hfbzO7Cuxeb/faUgSEMjTi2ftotJRmW7DfFMo=";
  };

  pythonRelaxDeps = [
    "pandas"
    "pyarrow"
    "python-dateutil"
    "thrift"
  ];

  build-system = [
    poetry-core
  ];

  dependencies = [
    alembic
    lz4
    numpy
    oauthlib
    openpyxl
    pandas
    pyarrow
    pybreaker
    pyjwt
    python-dateutil
    sqlalchemy
    thrift
    requests
    urllib3
  ];
  pythonImportsCheck = [ "databricks" ];

  meta = {
    description = "Databricks SQL Connector for Python";
    homepage = "https://docs.databricks.com/dev-tools/python-sql-connector.html";
    license = lib.licenses.asl20;
  };
})
