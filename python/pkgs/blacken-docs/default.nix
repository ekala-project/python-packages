{
  black,
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  pytestCheckHook,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "blacken-docs";
  version = "1.21.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "adamchainz";
    repo = "blacken-docs";
    tag = finalAttrs.version;
    hash = "sha256-9Q5wm60lNg9LirTwrLAT9Fjy2mCOpkTGqU5X1npc/WE=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"uv-build>=0.12.1,<0.13"' '"uv-build"'
  '';

  build-system = [ uv-build ];

  dependencies = [ black ];

  nativeCheckInputs = [ pytestCheckHook ];

  meta = {
    homepage = "https://github.com/adamchainz/blacken-docs";
    description = "Run Black on Python code blocks in documentation files";
    license = lib.licenses.mit;
    mainProgram = "blacken-docs";
  };
})
