{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  unittestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "nameparser";
  version = "3.2.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-m+/NZUQVF2f2v4S3a7FY353Q2lveXh5aHtFpL36y4zk=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "nameparser" ];

  meta = {
    description = "Module for parsing human names into their individual components";
    homepage = "https://github.com/derek73/python-nameparser";
    license = lib.licenses.lgpl21Plus;
  };
})
