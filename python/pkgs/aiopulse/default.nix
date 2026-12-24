{
  lib,
  async-timeout,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  psutil,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiopulse";
  version = "0.7.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-vJ2zZ5puV/sdyvGg226X+Dfo/AuLxT5+XnFYUx3bZ+k=";
  };

  build-system = [ hatchling ];

  dependencies = [
    async-timeout
    psutil
  ];

  # Tests are not present

  pythonImportsCheck = [ "aiopulse" ];

  meta = {
    description = "Python Rollease Acmeda Automate Pulse hub protocol implementation";
    longDescription = ''
      The Rollease Acmeda Pulse Hub is a WiFi hub that communicates with
      Rollease Acmeda Automate roller blinds via a proprietary RF protocol.
      This module communicates over a local area network using a propriatery
      binary protocol to issues commands to the Pulse Hub.
    '';
    homepage = "https://github.com/atmurray/aiopulse";
    license = lib.licenses.asl20;
  };
})
