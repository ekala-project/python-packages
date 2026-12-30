{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  botocore,
}:

buildPythonPackage (finalAttrs: {
  pname = "s3transfer";
  version = "0.19.5";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "boto";
    repo = "s3transfer";
    tag = finalAttrs.version;
    hash = "sha256-ZbP7wRSyDOmjpABU+yyklooy0wGfiuXQ4Hy1pBblpYQ=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    botocore
  ];

  pythonImportsCheck = [ "s3transfer" ];

  meta = {
    description = "Library for managing Amazon S3 transfers";
    homepage = "https://github.com/boto/s3transfer";
    license = lib.licenses.asl20;
  };
})
