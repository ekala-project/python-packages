{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pyjwt,
  python-dateutil,
  requests,
  responses,
  setuptools,
  urllib3,
}:

buildPythonPackage (finalAttrs: {
  pname = "ibm-cloud-sdk-core";
  version = "3.28.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "IBM";
    repo = "python-sdk-core";
    tag = "v${finalAttrs.version}";
    hash = "sha256-zFJ38rSZ8a7/H1nvdXi9uia8f/leXWqEopWiJyk8/mI=";
  };

  pythonRelaxDeps = [
    "python_dateutil"
    "requests"
  ];

  build-system = [ setuptools ];

  dependencies = [
    pyjwt
    python-dateutil
    requests
    urllib3
  ];
  meta = {
    description = "Client library for the IBM Cloud services";
    homepage = "https://github.com/IBM/python-sdk-core";
    license = lib.licenses.asl20;
  };
})
