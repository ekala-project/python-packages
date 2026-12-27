{
  lib,
  buildPythonPackage,
  fetchPypi,
  openssl,
  setuptools,
  certifi,
  cryptography,
  pylsqpack,
  pyopenssl,
  service-identity,
}:

buildPythonPackage (finalAttrs: {
  pname = "aioquic";
  version = "1.10.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-Opej5xZisQGtsh8chKx6JsAH6/0h4XPh7kOQwlCcVws=";
  };

  build-system = [ setuptools ];

  buildInputs = [ openssl ];

  dependencies = [
    certifi
    cryptography
    # aioquic >= 1.8 requires pylsqpack >= 1.1.1; only consumer in this repo
    (pylsqpack.overridePythonAttrs (old: rec {
      version = "1.1.1";
      src = fetchPypi {
        pname = "pylsqpack";
        inherit version;
        hash = "sha256-0g2SDMrIqsX/osZfooFrdvbRHEe5sBFFrXhvwjmcGzs=";
      };
    }))
    pyopenssl
    service-identity
  ];

  pythonImportsCheck = [ "aioquic" ];

  meta = {
    description = "Implementation of QUIC and HTTP/3";
    homepage = "https://github.com/aiortc/aioquic";
    license = lib.licenses.bsd3;
  };
})
