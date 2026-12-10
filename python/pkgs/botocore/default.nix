{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  jmespath,
  python-dateutil,
  urllib3,
}:

buildPythonPackage (finalAttrs: {
  pname = "botocore";
  version = "1.44.14";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "boto";
    repo = "botocore";
    tag = finalAttrs.version;
    hash = "sha256-Uz2+bonsxEmlsktjDL9xiArGW4HXAl+Kwi9vcrfeXLM=";
  };

  pythonRelaxDeps = [ "python-dateutil" ];

  build-system = [
    setuptools
  ];

  dependencies = [
    jmespath
    python-dateutil
    urllib3
  ];

  pythonImportsCheck = [ "botocore" ];

  meta = {
    description = "Low-level interface to a growing number of Amazon Web Services";
    homepage = "https://github.com/boto/botocore";
    license = lib.licenses.asl20;
  };
})
