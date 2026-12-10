{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  cffi,
  isPyPy,
  pkgs,
  setuptools,
  pycparser,
}:

buildPythonPackage (finalAttrs: {
  pname = "brotlicffi";
  version = "1.2.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-hyper";
    repo = "brotlicffi";
    tag = "v${finalAttrs.version}";
    hash = "sha256-N2zxPLsCaXcLpthGvbaKerWayo3ZGMOQ0Is5cpgXGKA=";
  };

  build-system = [ setuptools ];

  buildInputs = [
    pkgs.brotli.dev
    pkgs.brotli.lib
  ];

  propagatedNativeBuildInputs = [ cffi ];

  dependencies = [ cffi ] ++ lib.optional isPyPy pycparser;

  preBuild = ''
    export USE_SHARED_BROTLI=1
  '';
  # Test data is only available from libbrotli git checkout, not brotli.src
  pythonImportsCheck = [ "brotlicffi" ];

  meta = {
    description = "Python CFFI bindings to the Brotli library";
    homepage = "https://github.com/python-hyper/brotlicffi";
    license = lib.licenses.mit;
  };
})
