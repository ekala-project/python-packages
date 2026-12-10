{
  lib,
  buildPythonPackage,
  cogapp,
  datasette,
  fetchFromGitHub,
  # build-system
  uv-build,
  pytest-mock,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "datasette-publish-fly";
  version = "1.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "simonw";
    repo = "datasette-publish-fly";
    tag = finalAttrs.version;
    hash = "sha256-mnfmcKeUp3AlnN92qL7UBvhFLcDSXT3AYOjvwI9x5M8=";
  };

  build-system = [ uv-build ];

  dependencies = [ datasette ];

  nativeCheckInputs = [
    cogapp
    pytest-mock
    pytestCheckHook
  ];

  pythonImportsCheck = [ "datasette_publish_fly" ];

  meta = {
    description = "Datasette plugin for publishing data using Fly";
    homepage = "https://datasette.io/plugins/datasette-publish-fly";
    license = lib.licenses.asl20;
  };
})
