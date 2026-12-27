{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  orjson,
}:

buildPythonPackage (finalAttrs: {
  pname = "browserforge";
  version = "2.1.0";
  pyproject = true;

  # GitHub source lacks the bundled data files, which are generated at release time
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-5xVp8sPJzz3iJAC+xL1aKhcc8SEJj4Nmij4JcSPSWvw=";
  };

  build-system = [ hatchling ];

  optional-dependencies = {
    all = [ orjson ];
  };

  # Module has no test

  pythonImportsCheck = [ "browserforge" ];

  meta = {
    description = "Intelligent browser header & fingerprint generator";
    homepage = "https://github.com/daijro/browserforge";
    license = lib.licenses.asl20;
  };
})
