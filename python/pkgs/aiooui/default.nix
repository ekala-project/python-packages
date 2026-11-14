{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  pytest-asyncio,
  pytest-cov-stub,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiooui";
  version = "0.1.11";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Bluetooth-Devices";
    repo = "aiooui";
    tag = "v${finalAttrs.version}";
    hash = "sha256-cHJlKexk20zWGSUbmj7ZEkHwhMWLtSzkOAgf9Y8w7Ng=";
  };

  build-system = [ poetry-core ];
  pythonImportsCheck = [ "aiooui" ];

  meta = {
    description = "Async OUI lookups";
    homepage = "https://github.com/Bluetooth-Devices/aiooui";
    license = lib.licenses.mit;
  };
})
