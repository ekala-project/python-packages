{
  lib,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-commerce";
  version = "6.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_commerce";
    inherit (finalAttrs) version;
    hash = "sha256-5KMvKvaEAgsC4ehH0tlAYE3b1gECYSYsM3kf/Gkv3q4=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  # has no tests
  pythonImportsCheck = [ "azure.mgmt.commerce" ];

  meta = {
    description = "This is the Microsoft Azure Commerce Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
