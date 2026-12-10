{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  click,
  prompt-toolkit,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "click-repl";
  version = "0.4.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "click-contrib";
    repo = "click-repl";
    tag = finalAttrs.version;
    hash = "sha256-tUt6wGUGvFU7jmgZSDA+xIBrRfbq8VUABWOzdm1RPJw=";
  };

  build-system = [ setuptools ];

  dependencies = [
    click
    prompt-toolkit
    typing-extensions
  ];

  pythonImportsCheck = [ "click_repl" ];

  meta = {
    homepage = "https://github.com/click-contrib/click-repl";
    description = "Subcommand REPL for click apps";
    license = lib.licenses.mit;
  };
})
