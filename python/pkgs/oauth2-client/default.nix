{
  lib,
  buildPythonPackage,
  fetchPypi,
  poetry-core,
  requests,
}:

buildPythonPackage (finalAttrs: {
  pname = "oauth2-client";
  version = "1.4.4";
  pyproject = true;

  src = fetchPypi {
    pname = "oauth2_client";
    inherit (finalAttrs) version;
    hash = "sha256-f2Km3Hn/hqqIHHG71Z+G1jinsH68jQm6YOI2E244p3I=";
  };

  build-system = [
    poetry-core
  ];

  dependencies = [
    requests
  ];

  pythonImportsCheck = [
    "oauth2_client"
  ];

  meta = {
    description = "Client library for OAuth2";
    homepage = "https://pypi.org/project/oauth2-client/";
    license = lib.licenses.asl20;
  };
})
