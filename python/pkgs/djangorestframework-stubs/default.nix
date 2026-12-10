{
  lib,
  buildPythonPackage,
  django-stubs,
  fetchFromGitHub,
  mypy,
  py,
  coreapi,
  pytest-mypy-plugins,
  requests,
  types-pyyaml,
  uv-build,
  types-markdown,
  types-requests,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "djangorestframework-stubs";
  version = "3.18.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "typeddjango";
    repo = "djangorestframework-stubs";
    tag = finalAttrs.version;
    hash = "sha256-lqPe0+1i/URZoFWwrZB4nLnozQ6XVYLacHqXuyBQmEw=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.13.0,<0.14.0" "uv_build"
  '';

  build-system = [ uv-build ];

  dependencies = [
    django-stubs
    requests
    types-pyyaml
    types-requests
    typing-extensions
  ];

  optional-dependencies = {
    compatible-mypy = [ mypy ] ++ django-stubs.optional-dependencies.compatible-mypy;
    coreapi = [ coreapi ];
    markdown = [ types-markdown ];
  };
  meta = {
    description = "PEP-484 stubs for Django REST Framework";
    homepage = "https://github.com/typeddjango/djangorestframework-stubs";
    license = lib.licenses.mit;
  };
})
