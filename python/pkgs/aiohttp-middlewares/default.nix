{
  lib,
  aiohttp,
  buildPythonPackage,
  fetchFromGitHub,
  pytest-aiohttp,
  pytestCheckHook,
  uv-build,
  yarl,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiohttp-middlewares";
  version = "3.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "playpauseandstop";
    repo = "aiohttp-middlewares";
    tag = "v${finalAttrs.version}";
    hash = "sha256-vYYwUbAqIgwhipanaAIF8I5+d22nlUPF5KQFuo0R3o0=";
  };

  postPatch = ''
    sed -i "/addopts/d" pyproject.toml
  '';

  build-system = [ uv-build ];

  dependencies = [
    aiohttp
    yarl
  ];

  nativeCheckInputs = [
    pytest-aiohttp
    pytestCheckHook
  ];

  pythonImportsCheck = [ "aiohttp_middlewares" ];

  disabledTests = [
    # TRests are outdated
    "test_shield_middleware_funcitonal[DELETE-False]"
    "test_shield_middleware_funcitonal[GET-False]"
    "test_shield_middleware_funcitonal[POST-True]"
    "test_shield_middleware_funcitonal[PUT-False]"
  ];

  meta = {
    description = "Collection of useful middlewares for aiohttp.web applications";
    homepage = "https://github.com/playpauseandstop/aiohttp-middlewares";
    license = lib.licenses.bsd3;
  };
})
