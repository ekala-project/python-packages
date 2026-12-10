{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "crc32c";
  version = "2.9.post0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ICRAR";
    repo = "crc32c";
    tag = "v${finalAttrs.version}";
    hash = "sha256-bsNf1qDou1ejxKpeBByzifm5+LY3eUsTLj33+m2G8rI=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "crc32c" ];

  meta = {
    description = "Python software implementation and hardware API of CRC32C checksum algorithm";
    homepage = "https://github.com/ICRAR/crc32c";
    changelog = "https://github.com/ICRAR/crc32c/blob/master/CHANGELOG.md";
    license = lib.licenses.lgpl21;
  };
})
