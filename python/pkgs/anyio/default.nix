{
  stdenv,
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,

  # build-system
  setuptools-scm,

  # dependencies
  idna,
  typing-extensions,

  # optionals
  trio,
}:

buildPythonPackage (finalAttrs: {
  pname = "anyio";
  version = "4.16.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "agronholm";
    repo = "anyio";
    tag = finalAttrs.version;
    hash = "sha256-55tOEitGe9Fl76LR4RdP/1ixWI/HsQ1LxB6pY16uZvg=";
  };

  build-system = [ setuptools-scm ];

  dependencies = [
    idna
  ]
  ++ lib.optionals (pythonOlder "3.15") [
    typing-extensions
  ];

  optional-dependencies = {
    trio = [ trio ];
  };
  disabledTestMarks = [
    "network"
  ];

  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
    # Work around "OSError: AF_UNIX path too long"
    export TMPDIR="/tmp"
  '';
  pythonImportsCheck = [ "anyio" ];
  meta = {
    description = "High level compatibility layer for multiple asynchronous event loop implementations on Python";
    homepage = "https://github.com/agronholm/anyio";
    license = lib.licenses.mit;
  };
})
