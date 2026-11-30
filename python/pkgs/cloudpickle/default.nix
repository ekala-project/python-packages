{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  flit-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "cloudpickle";
  version = "3.1.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cloudpipe";
    repo = "cloudpickle";
    tag = "v${finalAttrs.version}";
    hash = "sha256-3GEmsJ/tFaVCcXsldYrItZJ2gE7Z2tPYrzdk+zVzlnU=";
  };

  build-system = [ flit-core ];

  pythonImportsCheck = [ "cloudpickle" ];

  meta = {
    description = "Extended pickling support for Python objects";
    homepage = "https://github.com/cloudpipe/cloudpickle";
    license = lib.licenses.bsd3;
  };
})
