{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  deprecation,
  python-dateutil,
}:

buildPythonPackage (finalAttrs: {
  pname = "cloudevents";
  version = "2.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cloudevents";
    repo = "sdk-python";
    tag = finalAttrs.version;
    hash = "sha256-d6Nww77kHblNoOglhQ85mO7e5sQ2KCn36ak6Q/2CYpM=";
  };

  build-system = [ hatchling ];

  dependencies = [
    deprecation
    python-dateutil
  ];

  pythonImportsCheck = [ "cloudevents" ];

  meta = {
    description = "Python SDK for CloudEvents";
    homepage = "https://github.com/cloudevents/sdk-python";
    license = lib.licenses.asl20;
  };
})
