{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  multiprocess,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "btest";
  version = "2.0-docs";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "zeek";
    repo = "btest";
    tag = "beta-${finalAttrs.version}";
    hash = "sha256-rWnUvXhgijEPuG2r2rNyJC23NKC8F+LV/7pVseYFLzM=";
  };

  build-system = [ setuptools ];

  dependencies = [ multiprocess ];

  # No tests available and no module to import

  meta = {
    description = "Generic Driver for Powerful System Tests";
    homepage = "https://github.com/zeek/btest";
    license = lib.licenses.bsd3;
  };
})
