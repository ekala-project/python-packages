{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "configupdater";
  version = "4.2";
  pyproject = true;

  src = fetchPypi {
    pname = "configupdater";
    inherit (finalAttrs) version;
    hash = "sha256-sa5ysJhwNloA/IkGjSM0BOrWW5z5C3XqIZhAj+JLSnY=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonImportsCheck = [ "configupdater" ];

  meta = {
    description = "Parser like ConfigParser but for updating configuration files";
    homepage = "https://configupdater.readthedocs.io/en/latest/";
    license = with lib.licenses; [
      mit
      psfl
    ];
  };
})
