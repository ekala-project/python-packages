{
  lib,
  bluetooth-adapters,
  btsocket,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  pyric,
  usb-devices,
}:

buildPythonPackage (finalAttrs: {
  pname = "bluetooth-auto-recovery";
  version = "1.7.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Bluetooth-Devices";
    repo = "bluetooth-auto-recovery";
    tag = "v${finalAttrs.version}";
    hash = "sha256-thZASinWkZs8SoQlz9ULasl0b4Sf6bO2rjNyUgFDy0g=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    bluetooth-adapters
    btsocket
    pyric
    usb-devices
  ];

  pythonImportsCheck = [ "bluetooth_auto_recovery" ];

  meta = {
    description = "Library for recovering Bluetooth adapters";
    homepage = "https://github.com/Bluetooth-Devices/bluetooth-auto-recovery";
    license = lib.licenses.mit;
  };
})
