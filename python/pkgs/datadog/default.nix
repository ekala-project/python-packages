{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  requests,
}:

buildPythonPackage (finalAttrs: {
  pname = "datadog";
  version = "0.56.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "DataDog";
    repo = "datadogpy";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ylSCZ59z9Scw/K34mqL0CZDEBoET4n7k5XcgpFkZrbU=";
  };

  build-system = [ hatchling ];

  dependencies = [ requests ];

  pythonImportsCheck = [ "datadog" ];

  meta = {
    description = "Datadog Python library";
    homepage = "https://github.com/DataDog/datadogpy";
    license = lib.licenses.bsd3;
  };
})
