{
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  pytestCheckHook,
  versionCheckHook,

  colorama,
  colorlog,
  packaging,
  parse,
  pathspec,
  prompt-toolkit,
  pydantic,
  psutil,
  requests,
  resolvelib,
  ruamel-yaml,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "mcdreforged";
  version = "2.16.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "MCDReforged";
    repo = "MCDReforged";
    tag = "v${finalAttrs.version}";
    hash = "sha256-HqvShLKDVcpXlyMnVLUmzlqSo4VpH59ls7/iCpSH4CQ=";
  };

  build-system = [ setuptools ];

  dependencies = [
    colorama
    colorlog
    packaging
    parse
    pathspec
    prompt-toolkit
    pydantic
    psutil
    requests
    resolvelib
    ruamel-yaml
    typing-extensions
  ];

  nativeCheckInputs = [
    pytestCheckHook
    versionCheckHook
  ];

  pythonRelaxDeps = [ "ruamel.yaml" ];

  meta = {
    longDescription = ''
      MCDReforged (abbreviated as MCDR) is a tool which provides the
      management ability of the Minecraft server using custom plugin
      system.  It doesn't need to modify or mod the original Minecraft
      server at all.

      From in-game calculator, player high-light, to manipulate
      scoreboard, manage structure file and backup / load backup, you
      can implement these by using MCDR and related plugins.
    '';
    description = "Minecraft server control tool";
    homepage = "https://mcdreforged.com";
    license = lib.licenses.lgpl3Only;
    mainProgram = "mcdreforged";
  };
})
