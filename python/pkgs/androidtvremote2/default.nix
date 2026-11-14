{
  lib,
  aiofiles,
  buildPythonPackage,
  cryptography,
  fetchFromGitHub,
  protobuf,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "androidtvremote2";
  version = "0.3.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "tronikos";
    repo = "androidtvremote2";
    tag = "v${finalAttrs.version}";
    hash = "sha256-h6ChwRkR+aZRh/Qp7jlkxc7dPRtUrdDK9p59qCaM7n8=";
  };

  build-system = [ setuptools ];

  dependencies = [
    aiofiles
    cryptography
    protobuf
  ];

  pythonImportsCheck = [ "androidtvremote2" ];

  # Module only has a dummy test

  meta = {
    description = "Library to interact with the Android TV Remote protocol v2";
    homepage = "https://github.com/tronikos/androidtvremote2";
    license = lib.licenses.asl20;
  };
})
