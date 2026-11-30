{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  aiohttp,
  wakeonlan,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiowebostv";
  version = "2.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "home-assistant-libs";
    repo = "aiowebostv";
    tag = "v${finalAttrs.version}";
    hash = "sha256-yYOlr5AQZR+CpmuCRNUx8UE5P+gJiaQdN/JkN5GSaxA=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
  '';

  build-system = [ setuptools ];

  dependencies = [
    aiohttp
    wakeonlan
  ];

  # Module doesn't have tests

  pythonImportsCheck = [ "aiowebostv" ];

  meta = {
    description = "Module to interact with LG webOS based TV devices";
    homepage = "https://github.com/home-assistant-libs/aiowebostv";
    license = lib.licenses.asl20;
  };
})
