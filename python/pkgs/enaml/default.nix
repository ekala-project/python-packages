{
  lib,
  atom,
  buildPythonPackage,
  bytecode,
  cppy,
  fetchFromGitHub,
  kiwisolver,
  pegen,
  qtpy,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "enaml";
  version = "0.20.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "nucleic";
    repo = "enaml";
    tag = finalAttrs.version;
    hash = "sha256-Uh4u2MSscMFNuMcQjB8mA/fvjG+6aByXOG5oW2pCVD0=";
  };

  build-system = [
    cppy
    setuptools
    setuptools-scm
  ];

  dependencies = [
    atom
    bytecode
    kiwisolver
    pegen
    qtpy
  ];

  # qt bindings cannot be found during tests

  pythonImportsCheck = [
    "enaml"
    "enaml.applib"
    "enaml.core"
    "enaml.core.parser"
    "enaml.layout"
    # qt bindings cannot be found during checking
    #"enaml.qt"
    #"enaml.qt.docking"
    "enaml.scintilla"
    "enaml.stdlib"
    "enaml.widgets"
    "enaml.workbench"
  ];

  meta = {
    description = "Declarative User Interfaces for Python";
    homepage = "https://github.com/nucleic/enaml";
    license = lib.licenses.bsd3;
  };
})
