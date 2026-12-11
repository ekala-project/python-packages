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
  pname = "mdformat-gfm-alerts";
  version = "2.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "KyleKing";
    repo = "mdformat-gfm-alerts";
    tag = "v${finalAttrs.version}";
    hash = "sha256-o8cl0yBugYSRClP36OvZEsLSOb0n8fHriNbqJmBVzDo=";
  };

  build-system = [ uv-build ];

  dependencies = [
    mdformat
    mdit-py-plugins
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "mdformat_gfm_alerts" ];

  meta = {
    description = "Format 'GitHub Markdown Alerts', which use blockquotes to render admonitions";
    homepage = "https://github.com/KyleKing/mdformat-gfm-alerts";
    license = lib.licenses.mit;
  };
})
