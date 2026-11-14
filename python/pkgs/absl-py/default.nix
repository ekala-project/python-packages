{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "absl-py";
  version = "2.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "abseil";
    repo = "abseil-py";
    tag = "v${finalAttrs.version}";
    hash = "sha256-2SCdJFXzUzsLlDO7PwmTDEqn1QShguN1EbukY5T0ZU8=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "absl" ];

  meta = {
    description = "Abseil Python Common Libraries";
    homepage = "https://github.com/abseil/abseil-py";
    license = lib.licenses.asl20;
  };
})
