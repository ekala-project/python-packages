{
  aiohttp,
  appdirs,
  buildPythonPackage,
  click,
  cryptography,
  fetchFromGitHub,
  grpcio,
  humanize,
  lib,
  libusb-package,
  libusb1,
  platformdirs,
  prettytable,
  prompt-toolkit,
  protobuf,
  pyee,
  pyserial,
  pyserial-asyncio,
  pyusb,
  setuptools,
  setuptools-scm,
  tomli,
  websockets,
}:

buildPythonPackage (finalAttrs: {
  pname = "bumble";
  version = "0.0.237";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "google";
    repo = "bumble";
    tag = "v${finalAttrs.version}";
    hash = "sha256-H4uDx68crOQ9mdlpKKib9LytTm2+GQe1TLPGv12fby0=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonRelaxDeps = [
    "libusb-package"
    "tomli"
  ];

  dependencies = [
    aiohttp
    appdirs
    click
    cryptography
    grpcio
    humanize
    libusb-package
    libusb1
    platformdirs
    prettytable
    prompt-toolkit
    protobuf
    pyee
    pyserial
    pyserial-asyncio
    pyusb
    tomli
    websockets
  ];

  pythonImportsCheck = [ "bumble" ];
  meta = {
    description = "Bluetooth Stack for Apps, Emulation, Test and Experimentation";
    homepage = "https://github.com/google/bumble";
    license = lib.licenses.asl20;
  };
})
