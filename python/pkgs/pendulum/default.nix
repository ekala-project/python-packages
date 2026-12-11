{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  poetry-core,
  rustPlatform,

  # native dependencies
  iconv,

  # dependencies
  python-dateutil,
  tzdata,
}:

buildPythonPackage (finalAttrs: {
  pname = "pendulum";
  version = "3.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "sdispater";
    repo = "pendulum";
    rev = "${finalAttrs.version}";
    hash = "sha256-BZZhSvO9G9EIY3yEVmufZzPqIFfVlTZkPqJowhHCjdY=";
  };

  cargoRoot = "rust";
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    sourceRoot = "${finalAttrs.src.name}/rust";
    hash = "sha256-Mkd5/UtxGppysFX3WoYtYqatHW4J3q7iH9MBN/jSfZM=";
  };

  nativeBuildInputs = [
    poetry-core
    rustPlatform.maturinBuildHook
    rustPlatform.cargoSetupHook
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];

  dependencies = [
    python-dateutil
    tzdata
  ];

  pythonImportsCheck = [ "pendulum" ];

  meta = {
    description = "Python datetimes made easy";
    homepage = "https://github.com/sdispater/pendulum";
    license = lib.licenses.mit;
  };
})
