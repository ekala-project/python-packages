{
  lib,
  build,
  buildPythonPackage,
  fetchFromGitHub,
  flit-core,
  packaging,
  pyproject-hooks,
}:

buildPythonPackage (finalAttrs: {
  pname = "build";
  version = "1.6.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pypa";
    repo = "build";
    tag = finalAttrs.version;
    hash = "sha256-gzNjBVxt2x1qeNyPfJ+thp33/AYyyxAri+Pcd+UVow4=";
  };

  build-system = [ flit-core ];

  pythonRemoveDeps = [ "importlib-metadata" ];

  dependencies = [
    packaging
    pyproject-hooks
  ];

  # We need to disable tests because this package is part of the bootstrap chain
  # and its test dependencies cannot be built yet when this is being built.

  pythonImportsCheck = [ "build" ];

  meta = {
    mainProgram = "pyproject-build";
    description = "Simple, correct PEP517 package builder";
    longDescription = ''
      build will invoke the PEP 517 hooks to build a distribution package. It
      is a simple build tool and does not perform any dependency management.
    '';
    homepage = "https://github.com/pypa/build";
    license = lib.licenses.mit;
  };
})
