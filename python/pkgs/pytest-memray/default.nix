{
  lib,
  anyio,
  buildPythonPackage,
  fetchFromGitHub,
  flaky,
  hatchling,
  hatch-vcs,
  memray,
  pytest,
  pytest-xdist,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-memray";
  version = "1.11.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "bloomberg";
    repo = "pytest-memray";
    tag = "v${finalAttrs.version}";
    hash = "sha256-BDJsEtC5vdXzBFhZ31j5xY+XUDXG0IMdIo4G/TLtZck=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [ memray ];

  buildInputs = [ pytest ];
  pythonImportsCheck = [ "pytest_memray" ];

  meta = {
    description = "Pytest plugin for easy integration of memray memory profiler";
    homepage = "https://github.com/bloomberg/pytest-memray";
    license = lib.licenses.asl20;
  };
})
