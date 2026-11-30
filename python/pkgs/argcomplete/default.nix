{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "argcomplete";
  version = "3.8.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "kislyuk";
    repo = "argcomplete";
    tag = "v${finalAttrs.version}";
    hash = "sha256-dKlIqqvA2/eoNvCbU+aN3jQA641k/hzhtKdCKNhzrJs=";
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
