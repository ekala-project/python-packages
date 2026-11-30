{
  lib,
  fetchPypi,
  buildPythonPackage,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "configargparse";
  version = "1.10.2";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-LesLPW1G/24yGPzTUBJ1B8XjwR4hyAcqn7JFMd/JvUo=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonImportsCheck = [ "configargparse" ];

  meta = {
    homepage = "https://github.com/bw2/ConfigArgParse";
    description = "Drop-in replacement for argparse";
    license = lib.licenses.mit;
  };
})
