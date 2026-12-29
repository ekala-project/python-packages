{
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "libvalkey";
  version = "4.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "valkey-io";
    repo = "libvalkey-py";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-L8qbJxMbYL/0fujzm5aRQAD/gm8UO8USgiwsLeMs6Ag=";
  };

  # SourceFileLoader.load_module was removed in Python 3.15
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "module = loader.load_module()" "" \
      --replace-fail "return module.__version__" "return '${finalAttrs.version}'"
  '';

  build-system = [ setuptools ];

  pythonImportsCheck = [ "libvalkey" ];
  meta = {
    description = "Python wrapper for libvalkey";
    homepage = "https://github.com/valkey-io/libvalkey-py";
    license = lib.licenses.mit;
  };
})
