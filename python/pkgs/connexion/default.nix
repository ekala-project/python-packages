{
  lib,
  stdenv,
  fetchFromGitHub,
  buildPythonPackage,

  # build-system
  uv-build,

  # dependencies
  asgiref,
  httpx,
  inflection,
  jsonschema,
  jinja2,
  python-multipart,
  pyyaml,
  referencing,
  requests,
  starlette,
  typing-extensions,
  werkzeug,

  # optional-dependencies
  a2wsgi,
  flask,
  swagger-ui-bundle,
  uvicorn,

  # tests
  pytest-aiohttp,
  testfixtures,
}:

buildPythonPackage (finalAttrs: {
  pname = "connexion";
  version = "3.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "spec-first";
    repo = "connexion";
    tag = finalAttrs.version;
    hash = "sha256-PdhKfLLXitN6iqxBllwN2JJ3DPHtu/CLdLA6rJ0+KIg=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'version = "3.0.dev0"' 'version = "${finalAttrs.version}"' \
      --replace-fail '"uv_build>=0.10.9,<0.11.0"' '"uv_build"'
  '';

  build-system = [ uv-build ];

  dependencies = [
    asgiref
    httpx
    inflection
    jsonschema
    jinja2
    python-multipart
    pyyaml
    referencing
    requests
    starlette
    typing-extensions
    werkzeug
  ];

  optional-dependencies = {
    flask = [
      a2wsgi
      flask
    ];
    swagger-ui = [ swagger-ui-bundle ];
    uvicorn = [ uvicorn ];
  };
  meta = {
    description = "Swagger/OpenAPI First framework on top of Flask";
    homepage = "https://github.com/spec-first/connexion";
    license = lib.licenses.asl20;
    mainProgram = "connexion";
  };
})
