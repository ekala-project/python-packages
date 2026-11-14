{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "backrefs";
  version = "8.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "facelessuser";
    repo = "backrefs";
    tag = finalAttrs.version;
    hash = "sha256-GzoOsfyqddwu1mEK9R25vza7YOc7P5Z8B4qASt2zSOk=";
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
