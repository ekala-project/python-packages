{
  lib,
  aiohttp,
  aioresponses,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-asyncio,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiopegelonline";
  version = "0.1.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mib1185";
    repo = "aiopegelonline";
    tag = "v${finalAttrs.version}";
    hash = "sha256-HzPrUqxByRCD4Rha3Pwvl+Ktm5ZaFbaTkIfglNOOnf0=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "setuptools==84.2.1" "setuptools"
  '';

  build-system = [ setuptools ];

  dependencies = [ aiohttp ];

  nativeCheckInputs = [
    aioresponses
    pytest-asyncio
    pytestCheckHook
  ];

  pythonImportsCheck = [ "aiopegelonline" ];

  meta = {
    description = "Library to retrieve data from PEGELONLINE";
    homepage = "https://github.com/mib1185/aiopegelonline";
    license = lib.licenses.asl20;
  };
})
