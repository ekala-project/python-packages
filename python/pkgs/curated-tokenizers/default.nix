{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  cython,
  setuptools,
  regex,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "curated-tokenizers";
  version = "2.0.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "explosion";
    repo = "curated-tokenizers";
    tag = "release-v${finalAttrs.version}";
    hash = "sha256-8wEgraTkZLAHSpqSWNJJnv0HtZ1nKqaqiIczAwwpnGA=";
    fetchSubmodules = true;
  };

  # Fix gcc15 build failures due to missing <cstdint>
  postPatch = ''
    sed -i '1i #include <cstdint>' sentencepiece/src/sentencepiece_processor.h

    # Fix Cython 3.3.0 crash in OptimizeBuiltinCalls on vocab.items()
    substituteInPlace curated_tokenizers/_bbpe.pyx \
      --replace-fail "def __init__(self, vocab: Dict[str, int], " "def __init__(self, vocab, "

    # Upstream caps cython <3.2 due to the crash worked around above
    substituteInPlace pyproject.toml \
      --replace-fail '"cython>=3.0,<3.2"' '"cython>=3.0"'
  '';

  build-system = [
    cython
    setuptools
  ];

  dependencies = [
    regex
  ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  # Explicitly set the path to avoid running vendored
  # sentencepiece tests.
  enabledTestPaths = [ "tests" ];

  preCheck = ''
    # avoid local paths, relative imports wont resolve correctly
    mv curated_tokenizers/tests tests
    rm -r curated_tokenizers
  '';

  pythonImportsCheck = [ "curated_tokenizers" ];

  meta = {
    description = "Lightweight piece tokenization library";
    homepage = "https://github.com/explosion/curated-tokenizers";
    license = lib.licenses.mit;
  };
})
