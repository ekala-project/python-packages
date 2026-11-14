{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  flit-core,
  pytest-xprocess,
}:

buildPythonPackage (finalAttrs: {
  pname = "cachelib";
  version = "0.17.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pallets";
    repo = "cachelib";
    tag = finalAttrs.version;
    hash = "sha256-nMzvP6DaIgYzJ85XaJalfLLf2kDy2mou7dqpft3BfG4=";
  };

  build-system = [ flit-core ];

  pythonImportsCheck = [ "cachelib" ];

  meta = {
    homepage = "https://github.com/pallets/cachelib";
    description = "Collection of cache libraries in the same API interface";
    license = lib.licenses.bsd3;
  };
})
