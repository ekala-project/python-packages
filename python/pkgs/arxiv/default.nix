{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  hatchling,
  hatch-vcs,

  # dependencies
  feedparser,
  lxml,
  requests,

  # tests
  mock,
}:
buildPythonPackage (finalAttrs: {
  pname = "arxiv";
  version = "4.1.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "lukasschwab";
    repo = "arxiv.py";
    tag = finalAttrs.version;
    hash = "sha256-7D3vxfFM++rXZjGdAzrsx5GrhzJnnsvCP+l/w5eC/VY=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [
    feedparser
    lxml
    requests
  ];
  pythonImportsCheck = [ "arxiv" ];

  meta = {
    description = "Python wrapper for the arXiv API";
    homepage = "https://github.com/lukasschwab/arxiv.py";
    license = lib.licenses.mit;
  };
})
