{
  biopython,
  buildPythonPackage,
  colorama,
  fetchFromGitHub,
  hatchling,
  lib,
  numpy,
  packaging,
  pytest-repeat,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "affine-gaps";
  version = "1.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "gata-bio";
    repo = "affine-gaps";
    tag = "v${finalAttrs.version}";
    hash = "sha256-lqanS7URHxtHOdTcvrCtNDtMGgM6UTyEwLFRXE8f/mU=";
  };

  # The Mojo toolchain (`max`) is not packaged; without it the build hook
  # falls back to a pure-Python wheel, so drop the toolchain requirements.
  postPatch = ''
    sed -i \
      -e '/"max>=/d' \
      -e '/"patchelf>=/d' \
      pyproject.toml
  '';

  build-system = [
    hatchling
    packaging
  ];

  dependencies = [
    colorama
    numpy
  ];

  pythonImportsCheck = [ "affinegaps" ];

  nativeCheckInputs = [
    biopython
    pytest-repeat
    pytestCheckHook
  ];

  enabledTestPaths = [ "test.py" ];

  meta = {
    homepage = "https://github.com/gata-bio/affine-gaps";
    license = lib.licenses.asl20;
    mainProgram = "affinegaps";
  };
})
