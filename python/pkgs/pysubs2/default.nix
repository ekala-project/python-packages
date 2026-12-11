{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "pysubs2";
  version = "1.9.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "tkarabela";
    repo = "pysubs2";
    tag = finalAttrs.version;
    hash = "sha256-C5bgL6wXAOVy/XinkPEGRhc81eCojhyWMXcOolsiNh4=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "pysubs2" ];

  meta = {
    homepage = "https://github.com/tkarabela/pysubs2";
    description = "Python library for editing subtitle files";
    mainProgram = "pysubs2";
    license = lib.licenses.mit;
  };
})
