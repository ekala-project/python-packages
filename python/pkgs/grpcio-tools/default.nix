{
  lib,
  buildPythonPackage,
  fetchPypi,
  protobuf,
  cython,
  grpcio,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "grpcio-tools";
  version = "1.86.0";
  pyproject = true;

  src = fetchPypi {
    pname = "grpcio_tools";
    inherit (finalAttrs) version;
    hash = "sha256-LwKiJWpllVj3bdBCF6gQZpaD0VZfRwTSaUWZo6aiNGQ=";
  };

  outputs = [
    "out"
    "dev"
  ];

  enableParallelBuilding = true;

  build-system = [
    cython
    setuptools
  ];

  pythonRelaxDeps = [
    "protobuf"
    "grpcio"
  ];

  dependencies = [
    protobuf
    grpcio
    setuptools
  ];

  # no tests in the package

  pythonImportsCheck = [ "grpc_tools" ];

  meta = {
    description = "Protobuf code generator for gRPC";
    license = lib.licenses.asl20;
    homepage = "https://grpc.io/grpc/python/";
  };
})
