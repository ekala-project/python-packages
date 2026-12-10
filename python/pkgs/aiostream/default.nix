{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiostream";
  version = "0.8.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-wp7v4hT+JxnCEeLlfTAbmT7akV72+aj8T/g/9le/SPw=";
  };

  build-system = [ setuptools ];

  dependencies = [ typing-extensions ];

  pythonImportsCheck = [ "aiostream" ];

  meta = {
    description = "Generator-based operators for asynchronous iteration";
    homepage = "https://aiostream.readthedocs.io";
    license = lib.licenses.gpl3Only;
  };
})
