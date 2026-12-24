{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  caio,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiofile";
  version = "3.14.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mosquito";
    repo = "aiofile";
    tag = finalAttrs.version;
    hash = "sha256-1mWxttMBiheJyPmS9uPH+Np5Hk4EFUsxHW1U0BuBF0Q=";
  };

  build-system = [ hatchling ];

  pythonRelaxDeps = [ "caio" ];

  dependencies = [ caio ];

  pythonImportsCheck = [ "aiofile" ];

  meta = {
    description = "File operations with asyncio support";
    homepage = "https://github.com/mosquito/aiofile";
    license = lib.licenses.asl20;
  };
})
