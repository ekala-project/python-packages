{
  lib,
  buildPythonPackage,
  datasette,
  fetchFromGitHub,
  # build-system
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "datasette-template-sql";
  version = "1.0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "simonw";
    repo = "datasette-template-sql";
    tag = finalAttrs.version;
    hash = "sha256-QTuzNYK1ZxmioLttmdDi+s1QccJJZbCz01p+eMX9A6I=";
  };

  build-system = [ uv-build ];

  dependencies = [ datasette ];

  # Tests require a running datasette instance

  pythonImportsCheck = [ "datasette_template_sql" ];

  meta = {
    description = "Datasette plugin for executing SQL queries from templates";
    homepage = "https://datasette.io/plugins/datasette-template-sql";
    license = lib.licenses.asl20;
  };
})
