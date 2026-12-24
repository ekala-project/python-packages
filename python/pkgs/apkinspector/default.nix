{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "apkinspector";
  version = "1.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "erev0s";
    repo = "apkInspector";
    tag = "v${finalAttrs.version}";
    hash = "sha256-v9r3RGs5IbinhDD/qq5869SJ2P6PS4aguD56xw9vQ3s=";
  };

  build-system = [ poetry-core ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "apkInspector" ];

  meta = {
    description = "Module designed to provide detailed insights into the zip structure of APK files";
    homepage = "https://github.com/erev0s/apkInspector";
    license = lib.licenses.asl20;
    mainProgram = "apkInspector";
  };
})
