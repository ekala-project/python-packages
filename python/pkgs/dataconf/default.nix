{
  lib,
  buildPythonPackage,
  fetchPypi,
  isodate,
  hatchling,
  pyhocon,
  pyparsing,
  python-dateutil,
  pyyaml,
  tomli-w,
}:
let
  pname = "dataconf";
  version = "4.0.0";
in
buildPythonPackage {
  inherit pname version;

  pyproject = true;

  dependencies = [
    isodate
    pyhocon
    pyparsing
    python-dateutil
    pyyaml
    tomli-w
  ];

  build-system = [ hatchling ];

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-7irNGJ3yKLjjbNh9fnkXQKwbxrqUAoRPuWlUNtaiKag=";
  };

  pythonImportsCheck = [ "dataconf" ];

  meta = {
    description = "Simple dataclasses configuration management for Python with hocon/json/yaml/properties/env-vars/dict/cli support";
    homepage = "https://github.com/zifeo/dataconf";
    license = lib.licenses.mpl20;
  };
}
