{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  packaging,
  pip,
}:

buildPythonPackage (finalAttrs: {
  pname = "pipcl";
  version = "13";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ArtifexSoftware";
    repo = "pipcl";
    tag = "v${finalAttrs.version}";
    hash = "sha256-QL55Jglm/QUAEp4J8nma0oBq5hJRMp8nOAtNxis5j4c=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    packaging
    pip
  ];

  pythonImportsCheck = [
    "pipcl"
  ];

  meta = {
    description = "Python packaging operations for use by setup.py";
    homepage = "https://github.com/ArtifexSoftware/pipcl";
    license = lib.licenses.agpl3Only;
  };
})
