{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  anyio,
}:

buildPythonPackage (finalAttrs: {
  pname = "watchgod";
  version = "0.8.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-yxH/ZmV777qU2CjjtiLV+3byL72hN281Xz5uUel9lFA=";
  };

  # SourceFileLoader.load_module was removed in Python 3.15
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "version = SourceFileLoader('version', 'watchgod/version.py').load_module()" "" \
      --replace-fail "version=str(version.VERSION)" "version='${finalAttrs.version}'"
  '';

  build-system = [ setuptools ];

  pythonRelaxDeps = [ "anyio" ];

  dependencies = [ anyio ];

  pythonImportsCheck = [ "watchgod" ];

  meta = {
    description = "Simple, modern file watching and code reload in python";
    homepage = "https://github.com/samuelcolvin/watchgod";
    license = lib.licenses.mit;
  };
})
