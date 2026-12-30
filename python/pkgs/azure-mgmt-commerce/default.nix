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
  version = "6.1.0b3";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_commerce";
    inherit (finalAttrs) version;
    hash = "sha256-QCKJ1ea5RKNJ03gWCym8+GItivk6DW6gUSXN45UmikI=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-mgmt-core
    isodate
    typing-extensions
  ];

  # has no tests
  pythonImportsCheck = [ "azure.mgmt.commerce" ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure Commerce Management Client Library";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
