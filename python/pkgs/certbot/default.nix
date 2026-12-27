{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  configargparse,
  acme,
  configobj,
  cryptography,
  distro,
  josepy,
  parsedatetime,
  pyrfc3339,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "certbot";
  version = "5.12.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "certbot";
    repo = "certbot";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ecg3i8qAT3lN2Ujpq5rMzfL0FWau4y+C3CKbejdKUIc=";
  };

  sourceRoot = "${finalAttrs.src.name}/certbot";

  build-system = [ setuptools ];

  dependencies = [
    configargparse
    acme
    configobj
    cryptography
    distro
    josepy
    parsedatetime
    pyrfc3339
  ];

  pythonImportsCheck = [ "certbot" ];

  meta = {
    homepage = "https://github.com/certbot/certbot";
    description = "ACME client that can obtain certs and extensibly update server configurations";
    platforms = lib.platforms.unix;
    mainProgram = "certbot";
    license = lib.licenses.asl20;
  };
})
