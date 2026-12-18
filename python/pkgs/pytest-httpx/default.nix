{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  httpx,
  pytest,
  pytest-asyncio,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-httpx";
  version = "0.36.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Colin-b";
    repo = "pytest_httpx";
    tag = "${finalAttrs.version}";
    hash = "sha256-gPobYuKuEATAKvtqWaBEWVp0K60UH2G2nBkO1qiifbw=";
  };

  nativeBuildInputs = [
    setuptools
    setuptools-scm
  ];

  buildInputs = [ pytest ];

  dependencies = [ httpx ];

  pythonRelaxDeps = [ "httpx" ];
  pythonImportsCheck = [ "pytest_httpx" ];

  meta = {
    description = "Send responses to httpx";
    homepage = "https://github.com/Colin-b/pytest_httpx";
    license = lib.licenses.mit;
  };
})
