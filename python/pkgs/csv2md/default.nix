{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  poetry-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "csv2md";
  version = "1.8.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "lzakharov";
    repo = "csv2md";
    tag = "v${finalAttrs.version}";
    hash = "sha256-4B1+Z6d1ozbDtRo7hzx+SdldmY3fdYQU4mJJ7mACPOk=";
  };

  build-system = [ poetry-core ];

  pythonImportsCheck = [ "csv2md" ];

  meta = {
    description = "Command line tool for converting CSV files into Markdown tables";
    homepage = "https://github.com/lzakharov/csv2md";
    license = lib.licenses.mit;
    mainProgram = "csv2md";
  };
})
