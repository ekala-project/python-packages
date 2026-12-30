{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  azure-common,
  azure-core,
  isodate,
  gitUpdater,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-search-documents";
  version = "41.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Azure";
    repo = "azure-sdk-for-python";
    tag = "azure-mgmt-containerservice_${finalAttrs.version}";
    hash = "sha256-S+nj8P1kNTOe6cM1hWJpwPQnDliyerJkhhepvqAMnDo=";
  };

  sourceRoot = "${finalAttrs.src.name}/sdk/search/azure-search-documents";

  build-system = [ setuptools ];

  dependencies = [
    azure-common
    azure-core
    isodate
  ];

  pythonImportsCheck = [ "azure.search.documents" ];

  # require devtools_testutils which is a internal package for azure-sdk

  passthru = {
    ekapkgs-update.include-prereleases = true;
    # multiple packages in the repo and the updater picks the wrong tag
    skipBulkUpdate = true;
  };

  meta = {
    description = "Microsoft Azure Cognitive Search Client Library for Python";
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/search/azure-search-documents";
    license = lib.licenses.mit;
  };
})
