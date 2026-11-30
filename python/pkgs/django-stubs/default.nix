{
  lib,
  buildPythonPackage,
  django-stubs-ext,
  django,
  fetchFromGitHub,
  uv-build,
  redis,
  mypy,
  oracledb,
  types-pyyaml,
  types-redis,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-stubs";
  version = "6.1.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "typeddjango";
    repo = "django-stubs";
    tag = finalAttrs.version;
    hash = "sha256-LRKC1ns7WvZVKiIVY3a55h9i0V8rp6e5GmfZg9DMKjg=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.12.0,<0.13.0" "uv_build"

    sed -i "/mypy/d" pytest.ini
  '';

  build-system = [ uv-build ];

  # django-stubs-ext in this repo lags behind (requires >=6.0.2)
  pythonRelaxDeps = [ "django-stubs-ext" ];

  dependencies = [
    django
    django-stubs-ext
    types-pyyaml
    typing-extensions
  ];

  optional-dependencies = {
    compatible-mypy = [ mypy ];
    oracle = [ oracledb ];
    redis = [
      redis
      types-redis
    ];
  };
  pythonImportsCheck = [ "django-stubs" ];

  meta = {
    description = "PEP-484 stubs for Django";
    homepage = "https://github.com/typeddjango/django-stubs";
    license = lib.licenses.mit;
  };
})
