{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "cogapp";
  version = "3.6.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "nedbat";
    repo = "cog";
    tag = "v${finalAttrs.version}";
    hash = "sha256-b2A7OBnseICBAoG1CrYF2oYnC7iscWyvObXoNLUUSfE=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "cogapp" ];

  meta = {
    description = "Code generator for executing Python snippets in source files";
    homepage = "https://nedbatchelder.com/code/cog";
    changelog = "https://github.com/nedbat/cog/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
    license = lib.licenses.mit;
  };
})
