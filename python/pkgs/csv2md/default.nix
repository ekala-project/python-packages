{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  poetry-core,
}:

buildPythonPackage (finalAttrs: {
  pname = "csv2md";
  version = "1.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "lzakharov";
    repo = "csv2md";
    tag = "v${finalAttrs.version}";
    hash = "sha256-By39ssYQa4mTNg7PlQt/U4pRAYDIAy22IM/8RiWyOgs=";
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
