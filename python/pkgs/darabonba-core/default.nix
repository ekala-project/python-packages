{
  lib,
  aiohttp,
  alibabacloud-tea,
  buildPythonPackage,
  fetchPypi,
  requests,
  setuptools,
  websocket-client,
}:

buildPythonPackage (finalAttrs: {
  pname = "darabonba-core";
  version = "1.0.11";
  pyproject = true;

  src = fetchPypi {
    pname = "darabonba_core";
    inherit (finalAttrs) version;
    hash = "sha256-j/0ld+vYVBXA9irmldp3h8E9r4A4WItRnpXngs4lkYM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    alibabacloud-tea
    requests
    websocket-client
  ];

  pythonImportsCheck = [ "Tea" ];

  # Module has no tests

  meta = {
    description = "The darabonba module of alibabaCloud Python SDK";
    homepage = "https://github.com/aliyun/tea-python";
    license = lib.licenses.asl20;
  };
})
