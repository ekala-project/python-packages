{
  lib,
  buildPythonPackage,
  cython,
  fetchFromGitHub,
  pytest-cov-stub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "pglast";
  version = "8.9";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "lelit";
    repo = "pglast";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-pqKwN/fCHp2E0dQSXJtBfL6MaoG6WBUwmq7n00Hjr0c=";
  };

  postPatch = ''
    sed -i -E 's/"(cython|setuptools)==[^"]*"/"\1"/' pyproject.toml
  '';

  build-system = [
    cython
    setuptools
  ];
  pythonImportsCheck = [
    "pglast"
    "pglast.parser"
  ];

  meta = {
    description = "PostgreSQL Languages AST and statements prettifier";
    homepage = "https://github.com/lelit/pglast";
    license = lib.licenses.gpl3Plus;
    mainProgram = "pgpp";
  };
})
