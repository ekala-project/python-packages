{
  lib,
  botocore,
  buildPythonPackage,
  fetchFromGitHub,
  jsonpickle,
  requests,
  setuptools,
  wrapt,
}:

buildPythonPackage (finalAttrs: {
  pname = "aws-xray-sdk";
  version = "2.16.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "aws";
    repo = "aws-xray-sdk-python";
    tag = finalAttrs.version;
    hash = "sha256-sdMnJsjdVUA8g1TXrx0B2+uNaVqSJ3AF7Dbwsr0TzE4=";
  };

  nativeBuildInputs = [ setuptools ];

  dependencies = [
    botocore
    jsonpickle
    requests
    wrapt
  ];
  pythonImportsCheck = [ "aws_xray_sdk" ];

  meta = {
    description = "AWS X-Ray SDK for the Python programming language";
    homepage = "https://github.com/aws/aws-xray-sdk-python";
    license = lib.licenses.asl20;
  };
})
