{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  prettytable,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiosomecomfort";
  version = "0.0.40";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mkmer";
    repo = "AIOSomecomfort";
    tag = finalAttrs.version;
    hash = "sha256-UkfbBbob5/PfBoKQ/Ltzo1HXVU+foIu+kyBnRnRFsMA=";
  };

  build-system = [
    setuptools
  ];

  pythonRelaxDeps = [
    "aiohttp"
  ];

  dependencies = [
    aiohttp
    prettytable
  ];

  pythonImportsCheck = [ "aiosomecomfort" ];

  # Tests only run on Windows, due to WindowsSelectorEventLoopPolicy

  meta = {
    description = "AsyicIO client for US models of Honeywell Thermostats";
    homepage = "https://github.com/mkmer/AIOSomecomfort";
    license = lib.licenses.gpl3Only;
  };
})
