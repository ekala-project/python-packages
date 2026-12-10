{
  lib,
  buildPythonPackage,
  fetchPypi,
  google-api-core,
  google-auth,
  grpc-google-iam-v1,
  grpcio,
  proto-plus,
  protobuf,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "google-cloud-dataform";
  version = "0.11.7";
  pyproject = true;

  src = fetchPypi {
    pname = "google_cloud_dataform";
    inherit (finalAttrs) version;
    hash = "sha256-zemCJTIDY9s7b+j1qUe6oXbpPKgpj1yGW5vAjVkr+6c=";
  };

  build-system = [ setuptools ];

  pythonRelaxDeps = [
    "protobuf"
  ];

  dependencies = [
    google-api-core
    google-auth
    grpc-google-iam-v1
    grpcio
    proto-plus
    protobuf
  ]
  ++ google-api-core.optional-dependencies.grpc;

  pythonImportsCheck = [
    "google.cloud.dataform"
    "google.cloud.dataform_v1beta1"
  ];

  pythonNamespaces = [ "google.cloud" ];

  meta = {
    description = "Google Cloud Dataform API client library";
    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-dataform";
    license = lib.licenses.asl20;
  };
})
