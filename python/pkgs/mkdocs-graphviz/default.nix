{
  lib,
  pkgs,
  buildPythonPackage,
  fetchFromGitLab,
  setuptools,
  markdown,
  mkdocs,
  pyyaml,
}:

buildPythonPackage (finalAttrs: {
  pname = "mkdocs-graphviz";
  version = "2.0.2";
  pyproject = true;

  src = fetchFromGitLab {
    owner = "rod2ik";
    repo = "mkdocs-graphviz";
    tag = "v${finalAttrs.version}";
    hash = "sha256-6s7lpH28wapxm+EHdjOAZzbm2fjVi0GA32CnWvyy6+I=";
  };

  # Use the `dot` binary provided by Nixpkgs.
  postPatch = ''
    substituteInPlace src/mkdocs_graphviz/renderer.py \
      --replace-fail 'args = ["dot",' 'args = ["${lib.getExe' pkgs.graphviz "dot"}",'
  '';

  build-system = [ setuptools ];

  dependencies = [
    markdown
    mkdocs
    pyyaml
  ];

  pythonImportsCheck = [ "mkdocs_graphviz" ];

  meta = {
    description = "Configurable Python markdown extension for graphviz and Mkdocs";
    homepage = "https://gitlab.com/rod2ik/mkdocs-graphviz";
    license = lib.licenses.gpl3Plus;
  };
})
