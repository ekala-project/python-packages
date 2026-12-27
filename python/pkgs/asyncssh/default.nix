{
  lib,
  bcrypt,
  buildPythonPackage,
  cryptography,
  fetchPypi,
  fido2,
  gssapi,
  ifaddr,
  libnacl,
  libsodium,
  nettle,
  openssh,
  openssl,
  pyopenssl,
  python-pkcs11,
  setuptools,
  stdenv,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "asyncssh";
  version = "2.25.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-Nh0wIZYK1Cap/KPS8H06+87W9Kp9KfPIFIrIKaT9t4k=";
  };

  build-system = [ setuptools ];

  dependencies = [
    cryptography
    nettle
    typing-extensions
  ];

  buildInputs = [ libsodium ];

  optional-dependencies = {
    bcrypt = [ bcrypt ];
    fido2 = [ fido2 ];
    ifaddr = [ ifaddr ];
    gssapi = [ gssapi ];
    libnacl = [ libnacl ];
    pkcs11 = [ python-pkcs11 ];
    pyOpenSSL = [ pyopenssl ];
  };
  pythonImportsCheck = [ "asyncssh" ];

  meta = {
    description = "Asynchronous SSHv2 Python client and server library";
    homepage = "https://asyncssh.readthedocs.io/";
    license = with lib.licenses; [
      epl20 # or
      gpl2Plus
    ];
  };
})
