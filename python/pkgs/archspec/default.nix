{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  jsonschema,
  poetry-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "archspec";
  version = "0.2.8";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "archspec";
    repo = "archspec";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-S9wYgXR+h3CDj33kneykv6Z33Zbpl4QVj4xWCORc0bo=";
  };

  build-system = [ poetry-core ];

  dependencies = [ jsonschema ];

  pythonImportsCheck = [ "archspec" ];

  meta = {
    description = "Library for detecting, labeling, and reasoning about microarchitectures";
    homepage = "https://archspec.readthedocs.io/";
    changelog = "https://github.com/archspec/archspec/releases/tag/${finalAttrs.src.tag}";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "archspec";
  };
})
