{
  lib,
  stdenv,
  buildPythonPackage,
  fetchPypi,

  # build-system
  hatch-argparse-manpage,
  hatchling,

  # dependencies
  packaging,
  pyxdg,
}:

buildPythonPackage (finalAttrs: {
  pname = "show-in-file-manager";
  version = "1.1.8";
  pyproject = true;

  src = fetchPypi {
    pname = "show_in_file_manager";
    inherit (finalAttrs) version;
    hash = "sha256-tdaUZGsuWTNy3ilVZQ3/9WZZIYy/CwrfXAIe9SWH36c=";
  };

  build-system = [
    hatch-argparse-manpage
    hatchling
  ];

  dependencies = [ packaging ] ++ lib.optional stdenv.hostPlatform.isLinux pyxdg;

  pythonImportsCheck = [ "showinfm" ];

  meta = {
    description = "Open the system file manager and select files in it";
    homepage = "https://github.com/damonlynch/showinfilemanager";
    license = lib.licenses.mit;
    mainProgram = "showinfilemanager";
  };
})
