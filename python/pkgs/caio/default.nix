{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "caio";
  version = "0.12.10";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mosquito";
    repo = "caio";
    tag = finalAttrs.version;
    hash = "sha256-MVjvXdvJU3PN1veklNNO+ZhqCVq24LoRcl84diWbCso=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "caio" ];

  meta = {
    description = "Python Async file IO library";
    homepage = "https://github.com/mosquito/caio";
    license = lib.licenses.asl20;
  };
})
