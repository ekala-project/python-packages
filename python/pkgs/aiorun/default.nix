{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  flit-core,
  pygments,
  pytestCheckHook,
  uvloop,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiorun";
  version = "2026.12.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cjrh";
    repo = "aiorun";
    tag = "v${finalAttrs.version}";
    hash = "sha256-dzq6yvA31zdBznPPmsGt0U8ugje2AaDve+G9v1BZXgA=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"flit_core >=4.0.2,<5"' '"flit_core"'
  '';

  build-system = [ flit-core ];

  dependencies = [ pygments ];

  nativeCheckInputs = [
    pytestCheckHook
    uvloop
  ];

  preBuild = ''
    export HOME=$TMPDIR
  '';

  pythonImportsCheck = [ "aiorun" ];

  meta = {
    description = "Boilerplate for asyncio applications";
    homepage = "https://github.com/cjrh/aiorun";
    license = lib.licenses.asl20;
  };
})
