{
  lib,
  stdenv,
  buildPythonPackage,
  cacert,
  cffi,
  fetchPypi,
  isPyPy,
  libgit2,
  setuptools,
}:

let
  # pygit2 1.21.x requires libgit2 1.9.x; libgit2 2.0 support is unreleased
  libgit2' = libgit2.v1_9;
in
buildPythonPackage (finalAttrs: {
  pname = "pygit2";
  version = "1.21.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-uDuBwFsqqVUu0KjVpdHCP25VJsLK4UeIRnGL0fo1Qzo=";
  };

  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
    export DYLD_LIBRARY_PATH="${libgit2'}/lib"
  '';

  build-system = [ setuptools ];

  buildInputs = [ libgit2' ];

  dependencies = lib.optionals (!isPyPy) [ cffi ];

  propagatedNativeBuildInputs = lib.optionals (!isPyPy) [ cffi ];
  # Tests require certificates
  # https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582674047
  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

  pythonImportsCheck = [ "pygit2" ];

  meta = {
    description = "Set of Python bindings to the libgit2 shared library";
    homepage = "https://github.com/libgit2/pygit2";
    license = lib.licenses.gpl2Only;
  };
})
