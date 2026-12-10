{
  lib,
  buildPythonPackage,
  defusedxml,
  flit-core,
  fetchFromGitHub,
  pytestCheckHook,
  sphinx,
}:

buildPythonPackage (finalAttrs: {
  pname = "breathe";
  version = "5.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "breathe-doc";
    repo = "breathe";
    rev = "v${finalAttrs.version}"; # 4.35.0 lacks sphinx 7.2+ compat
    hash = "sha256-is1vuqWhbpKgaet8ID7UEdp/CETLMxSySKk7IhQBmLo=";
  };

  build-system = [ flit-core ];

  dependencies = [ sphinx ];

  nativeCheckInputs = [
    defusedxml
    pytestCheckHook
  ];

  pythonImportsCheck = [ "breathe" ];

  meta = {
    description = "Sphinx Doxygen renderer";
    mainProgram = "breathe-apidoc";
    homepage = "https://github.com/breathe-doc/breathe";
    license = lib.licenses.bsd3;
  };
})
