{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "backrefs";
  version = "8.3.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "facelessuser";
    repo = "backrefs";
    tag = finalAttrs.version;
    hash = "sha256-ksKJlYEH59no24LJqZtoei/wr6FukKEU5f8eLTpW950=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "backrefs" ];

  meta = {
    description = "Wrapper around re or regex that adds additional back references";
    homepage = "https://github.com/facelessuser/backrefs";
    changelog = "https://github.com/facelessuser/backrefs/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
  };
})
