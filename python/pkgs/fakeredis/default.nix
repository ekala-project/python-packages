{
  lib,
  fetchPypi,
  buildPythonPackage,
  hatchling,
  redis,
  sortedcontainers,
}:

buildPythonPackage (finalAttrs: {
  pname = "fakeredis";
  version = "2.41.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-oQ2XGX5sbp6Yr/wQq7qfsO+pvFZxu8Ql3Kf0cGPCxXc=";
  };

  build-system = [ hatchling ];

  dependencies = [
    redis
    sortedcontainers
  ];

  pythonImportsCheck = [ "fakeredis" ];

  meta = {
    description = "Fake implementation of Redis API";
    homepage = "https://github.com/cunla/fakeredis-py";
    license = lib.licenses.bsd3;
  };
})
