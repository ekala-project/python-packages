{
  lib,
  aiofiles,
  buildPythonPackage,
  cython,
  fetchFromGitHub,
  pytest-asyncio,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiocsv";
  version = "1.4.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "MKuranowski";
    repo = "aiocsv";
    tag = "v${finalAttrs.version}";
    hash = "sha256-WSEVmrMSc0QD4BkEtGblxCPV7SZRk31UcSoM+XAl1DM=";
  };

  build-system = [
    cython
    setuptools
  ];

  dependencies = [ typing-extensions ];
  preBuild = ''
    export CYTHONIZE=1
  '';

  pythonImportsCheck = [ "aiocsv" ];
  meta = {
    description = "Library for for asynchronous CSV reading/writing";
    homepage = "https://github.com/MKuranowski/aiocsv";
    license = lib.licenses.mit;
  };
})
