{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  requests,
  toml,
  werkzeug,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-httpserver";
  version = "1.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "csernazs";
    repo = "pytest-httpserver";
    tag = finalAttrs.version;
    hash = "sha256-1KU+mEZLeR4VEAkgeXHFpLa9MTdJxDbH2kUpOwRX1G4=";
  };

  nativeBuildInputs = [ poetry-core ];

  dependencies = [ werkzeug ];
  pythonImportsCheck = [ "pytest_httpserver" ];

  meta = {
    description = "HTTP server for pytest to test HTTP clients";
    homepage = "https://www.github.com/csernazs/pytest-httpserver";
    license = lib.licenses.mit;
  };
})
