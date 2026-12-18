{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,

  # dependencies
  numpy,
}:

buildPythonPackage (finalAttrs: {
  pname = "pgvector";
  version = "0.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pgvector";
    repo = "pgvector-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-PseAIFks2f3VPn0oag599tI+cyQOdO3HlmTSNDXfoX4=";
  };

  build-system = [ setuptools ];

  dependencies = [ numpy ];

  pythonImportsCheck = [ "pgvector" ];

  meta = {
    description = "Pgvector support for Python";
    homepage = "https://github.com/pgvector/pgvector-python";
    license = lib.licenses.mit;
  };
})
