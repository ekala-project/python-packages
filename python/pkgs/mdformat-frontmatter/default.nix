{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  hatchling,

  # dependencies
  mdformat,
  mdit-py-plugins,
  ruamel-yaml,

  # tests
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "mdformat-frontmatter";
  version = "2.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "butler54";
    repo = "mdformat-frontmatter";
    tag = "v${finalAttrs.version}";
    hash = "sha256-RsHXvrNNlNpLcxl6SZFOK1YXtu7AsUh4+rapvf0dEsI=";
  };

  build-system = [ hatchling ];

  dependencies = [
    mdformat
    mdit-py-plugins
    ruamel-yaml
  ];

  pythonImportsCheck = [ "mdformat_frontmatter" ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  meta = {
    description = "Mdformat plugin to ensure frontmatter is respected";
    homepage = "https://github.com/butler54/mdformat-frontmatter";
    license = lib.licenses.mit;
  };
})
