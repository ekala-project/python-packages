{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  hatch-vcs,
  click,
}:

buildPythonPackage (finalAttrs: {
  pname = "click-option-group";
  version = "0.5.10";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "click-contrib";
    repo = "click-option-group";
    tag = "v${finalAttrs.version}";
    hash = "sha256-NfKQNF1YMz5YeEB8ypgscq7LLAc6LgCZ4PLe8EGOfZI=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [ click ];

  pythonImportsCheck = [ "click_option_group" ];

  meta = {
    description = "Option groups missing in Click";
    homepage = "https://github.com/click-contrib/click-option-group";
    license = lib.licenses.bsd3;
  };
})
