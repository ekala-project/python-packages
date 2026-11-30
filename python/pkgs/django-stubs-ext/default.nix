{
  lib,
  buildPythonPackage,
  django,
  fetchFromGitHub,
  uv-build,
  oracledb,
  pytest-mypy-plugins,
  pytest-xdist,
  redis,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-stubs-ext";
  version = "6.1.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "typeddjango";
    repo = "django-stubs";
    tag = finalAttrs.version;
    hash = "sha256-LRKC1ns7WvZVKiIVY3a55h9i0V8rp6e5GmfZg9DMKjg=";
  };

  postPatch = ''
    cd ext
    ln -s ../scripts

    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.12.0,<0.13.0" uv_build
  '';

  build-system = [ uv-build ];

  dependencies = [
    django
    typing-extensions
  ];

  optional-dependencies = {
    redis = [ redis ];
    oracle = [ oracledb ];
  };
  # Tests are not shipped with PyPI

  pythonImportsCheck = [ "django_stubs_ext" ];

  meta = {
    description = "Extensions and monkey-patching for django-stubs";
    homepage = "https://github.com/typeddjango/django-stubs";
    license = lib.licenses.mit;
  };
})
