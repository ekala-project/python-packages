{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  matplotlib,
  pygments,
  rich,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "catppuccin";
  version = "3.0.0";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "catppuccin";
    repo = "python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7zyCF0Fg/q0EZBZ11jMurYgbB5jhuAxsQGEu0UbB13c=";
  };

  build-system = [ hatchling ];

  optional-dependencies = {
    matplotlib = [ matplotlib ];
    pygments = [ pygments ];
    rich = [ rich ];
  };

  nativeCheckInputs = [
    pytestCheckHook
  ]
  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;

  pythonImportsCheck = [ "catppuccin" ];

  meta = {
    description = "Soothing pastel theme for Python";
    homepage = "https://github.com/catppuccin/python";
    license = lib.licenses.mit;
  };
})
