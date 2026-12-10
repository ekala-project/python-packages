{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  google-api-core,
  google-cloud-bigquery-storage,
  google-cloud-core,
  google-resumable-media,
  grpcio,
  proto-plus,
  protobuf,
  python-dateutil,
  requests,
  pyarrow ? null,
  db-dtypes,
  pandas,
  tqdm,
  ipython,
}:

buildPythonPackage (finalAttrs: {
  pname = "google-cloud-bigquery";
  version = "3.47.0";
  pyproject = true;

  src = fetchPypi {
    pname = "google_cloud_bigquery";
    inherit (finalAttrs) version;
    hash = "sha256-vKel/1IyYXLcjCkuRZKltGtJG2hyAQ0kLXZj2OqJsS8=";
  };

  build-system = [ setuptools ];

  pythonRelaxDeps = [ "python-dateutil" ];

  dependencies = [
    google-api-core
    google-cloud-bigquery-storage
    google-cloud-core
    google-resumable-media
    grpcio
    proto-plus
    protobuf
    python-dateutil
    requests
  ]
  ++ google-api-core.optional-dependencies.grpc;

  optional-dependencies = {
    bqstorage = [
      google-cloud-bigquery-storage
      grpcio
    ]
    ++ lib.optionals (pyarrow != null) [ pyarrow ];
    pandas = [
      db-dtypes
      pandas
    ]
    ++ lib.optionals (pyarrow != null) [ pyarrow ];
    tqdm = [ tqdm ];
    ipython = [ ipython ];
  };

  pythonImportsCheck = [
    "google.cloud.bigquery"
    "google.cloud.bigquery_v2"
  ];

  pythonNamespaces = [ "google.cloud" ];

  meta = {
    description = "Google BigQuery API client library";
    homepage = "https://github.com/googleapis/python-bigquery";
    license = lib.licenses.asl20;
  };
})
