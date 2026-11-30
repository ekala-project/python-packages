{
  lib,
  agate,
  buildPythonPackage,
  dbt-common,
  dbt-protos,
  fetchPypi,
  hatchling,
  mashumaro,
  protobuf,
  pytz,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "dbt-adapters";
  version = "1.24.6";
  pyproject = true;

  # missing tags on GitHub
  src = fetchPypi {
    pname = "dbt_adapters";
    inherit (finalAttrs) version;
    hash = "sha256-7lhUcBlijJfLwPdp841ypuk/NWnhFwuUSEPMQvnsh+s=";
  };

  build-system = [ hatchling ];

  pythonRelaxDeps = [
    "mashumaro"
    "protobuf"
  ];

  dependencies = [
    agate
    dbt-common
    dbt-protos
    mashumaro
    protobuf
    pytz
    typing-extensions
  ]
  ++ mashumaro.optional-dependencies.msgpack;

  pythonImportsCheck = [ "dbt.adapters" ];

  # circular dependencies
  meta = {
    description = "Set of adapter protocols and base functionality that supports integration with dbt-core";
    homepage = "https://github.com/dbt-labs/dbt-adapters";
    license = lib.licenses.asl20;
  };
})
