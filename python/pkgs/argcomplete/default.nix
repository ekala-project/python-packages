{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "argcomplete";
  version = "3.9.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "kislyuk";
    repo = "argcomplete";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LDx59PpXZ2mO8VgHK7wyXgT4us4sA27Ho4iqCyoLbc8=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  # Tries to build and install test packages which fails

  pythonImportsCheck = [ "argcomplete" ];

  meta = {
    description = "Bash tab completion for argparse";
    homepage = "https://kislyuk.github.io/argcomplete/";
    downloadPage = "https://github.com/kislyuk/argcomplete";
    license = lib.licenses.asl20;
  };
})
