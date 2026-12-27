{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  crc32c,
  future,
  pycryptodome,
  six,
}:

let
  version = "0.9.87";
in
buildPythonPackage {
  pname = "bce-python-sdk";
  inherit version;
  pyproject = true;

  src = fetchPypi {
    pname = "bce_python_sdk";
    inherit version;
    hash = "sha256-zkhhJEO4rIO3QeTIFHx64ckdqhWeU8RHZ5i+vyZ/ats=";
  };

  build-system = [ setuptools ];

  dependencies = [
    crc32c
    future
    pycryptodome
    six
  ];

  pythonImportsCheck = [ "baidubce" ];

  meta = {
    description = "Baidu Cloud Engine SDK for python";
    homepage = "https://github.com/baidubce/bce-sdk-python";
    license = lib.licenses.asl20;
  };
}
