{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  uv-build,
  mdformat,
  mdit-py-plugins,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "mdformat-admon";
  version = "2.1.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "KyleKing";
    repo = "mdformat-admon";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ATF339amkQ5KxtPc+7vlBpNhiS9lJbQozgc0ZRqNrXw=";
  };

  build-system = [ uv-build ];

  dependencies = [
    mdformat
    mdit-py-plugins
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  meta = {
    description = "Mdformat plugin for admonitions";
    homepage = "https://github.com/KyleKing/mdformat-admon";
    license = lib.licenses.mit;
  };
})
