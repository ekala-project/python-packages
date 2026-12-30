{
  lib,
  azure-common,
  azure-mgmt-core,
  buildPythonPackage,
  fetchPypi,
  msrest,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-mgmt-hdinsight";
  version = "9.1.0b3";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_mgmt_hdinsight";
    inherit (finalAttrs) version;
    hash = "sha256-oHqQgLfCjQrE9AN++YK/0TSeTg9LWYABVLo1oTGktGA=";
  };

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-mgmt-core
    msrest
  ];

  # no tests included

  pythonNamespaces = [ "azure.mgmt" ];

  pythonImportsCheck = [
    "azure.mgmt.hdinsight"
  ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure HDInsight Management Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/hdinsight/azure-mgmt-hdinsight";
    license = lib.licenses.mit;
  };
})
