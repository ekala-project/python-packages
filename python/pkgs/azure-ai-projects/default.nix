{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  wheel,
  azure-core,
  azure-identity,
  azure-storage-blob,
  httpx2,
  openai,
  isodate,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "azure-ai-projects";
  version = "2.12.1";
  pyproject = true;

  src = fetchPypi {
    pname = "azure_ai_projects";
    inherit (finalAttrs) version;
    hash = "sha256-t2OqRThRVrCIkTNnNIrvWHsBtD2mc/CLCSa1g9A2304=";
  };

  build-system = [
    setuptools
    wheel
  ];

  dependencies = [
    azure-core
    azure-identity
    azure-storage-blob
    httpx2
    openai
    isodate
    typing-extensions
  ];

  # requires openai>=3.0.0; only openai 2.x is packaged
  pythonRelaxDeps = [ "openai" ];

  pythonImportsCheck = [
    "azure.ai.projects"
  ];

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "Microsoft Azure AI Projects Client Library for Python";
    homepage = "https://pypi.org/project/azure-ai-projects/#history";
    license = lib.licenses.mit;
  };
})
