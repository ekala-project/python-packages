{
  lib,
  fetchPypi,
  # build-system
  setuptools,
  buildPythonPackage,
  dm-tree,
  numpy,
  absl-py,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "dm-env";
  version = "2.0";
  pyproject = true;

  src = fetchPypi {
    pname = "dm_env";
    inherit (finalAttrs) version;
    hash = "sha256-TAGPaEzUFzAoyKCOsfYlSKHq+balc7IUYchvaXc2nnI=";
  };

  build-system = [ setuptools ];

  buildInputs = [
    absl-py
    dm-tree
    numpy
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "dm_env" ];

  meta = {
    description = "Pure Python client for Apache Kafka";
    homepage = "https://github.com/dpkp/kafka-python";
    license = lib.licenses.asl20;
  };
})
