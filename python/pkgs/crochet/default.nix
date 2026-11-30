{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  setuptools-scm,
  twisted,
  wrapt,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "crochet";
  version = "2.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "itamarst";
    repo = "crochet";
    tag = finalAttrs.version;
    hash = "sha256-9ixXulAMcNohLjKfDTw3YPCrl9imAfW+Y68qFpG66mw=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    twisted
    wrapt
  ];

  pythonImportsCheck = [ "crochet" ];

  nativeCheckInputs = [ pytestCheckHook ];

  meta = {
    description = "Library that makes it easier to use Twisted from regular blocking code";
    homepage = "https://github.com/itamarst/crochet";
    license = lib.licenses.mit;
  };
})
