{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools-scm,
  cppy,
}:

buildPythonPackage (finalAttrs: {
  pname = "atom";
  version = "0.14.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "nucleic";
    repo = "atom";
    tag = finalAttrs.version;
    hash = "sha256-hktKA57ZT4HSRTtqqnznkGWBJJUPHu4mzlrRFO6FrjI=";
  };

  build-system = [
    setuptools-scm
    cppy
  ];

  pythonImportsCheck = [ "atom.api" ];

  meta = {
    description = "Memory efficient Python objects";
    homepage = "https://github.com/nucleic/atom";
    changelog = "https://github.com/nucleic/atom/releases/tag/${finalAttrs.version}";
    license = lib.licenses.bsd3;
  };
})
