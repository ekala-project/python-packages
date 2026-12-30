{
  lib,
  aiohttp,
  buildPythonPackage,
  certifi,
  circuitbreaker,
  crc32c,
  cryptography,
  fetchFromGitHub,
  pyjwt,
  pyopenssl,
  python-dateutil,
  pytz,
  setuptools,
  six,
  python-pkcs11,
  urllib3,
}:

buildPythonPackage (finalAttrs: {
  pname = "oci";
  version = "2.195.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "oracle";
    repo = "oci-python-sdk";
    tag = "v${finalAttrs.version}";
    hash = "sha256-o40zem+rksQyZCK4XnQ0PLMSZiRI2mILg9wQkjB7KJY=";
  };

  pythonRelaxDeps = [
    "crc32c"
    "python-dateutil"
    "cryptography"
    "python-pkcs11"
    "PyJWT"
    "urllib3"
  ];

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "setuptools>=78.1.1,<84" "setuptools"
  '';

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    certifi
    circuitbreaker
    crc32c
    cryptography
    pyjwt
    pyopenssl
    python-dateutil
    python-pkcs11
    pytz
    six
    urllib3
  ];

  # Tests fail: https://github.com/oracle/oci-python-sdk/issues/164

  pythonImportsCheck = [ "oci" ];

  meta = {
    description = "Oracle Cloud Infrastructure Python SDK";
    homepage = "https://github.com/oracle/oci-python-sdk";
    license = with lib.licenses; [
      asl20 # or
      upl
    ];
  };
})
