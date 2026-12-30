{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  isodate,
  setuptools,
  typing-extensions,
  msrest,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-cognitiveservices";
  version = "15.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_cognitiveservices";
    inherit (finalAttrs) version;
    hash = "sha256-JdwYgSHAsH/iHKSGrE/vXnZngNMUgp9DOwgwWQX7/ig=";
  };

  build-system = [ setuptools ];

  dependencies = [
    msrest
    azure-common
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  # Module has no tests

  pythonImportsCheck = [ "azure.mgmt.cognitiveservices" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Cognitive Services Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/cognitiveservices/azure-mgmt-cognitiveservices";
    license = lib.licenses.mit;
  };
})
