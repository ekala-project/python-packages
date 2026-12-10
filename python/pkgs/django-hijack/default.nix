{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  nix-update-script,

  # build-system
  flit-gettext,
  flit-scm,

  # dependencies
  django,

  # tests
  pytest-cov-stub,
  pytest-django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-hijack";
  version = "3.8.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-hijack";
    repo = "django-hijack";
    tag = finalAttrs.version;
    hash = "sha256-NaWbpZqrQir5gHp5eEYvJs5t9cW9BAWVUoLVv0PpMls=";
  };

  build-system = [
    flit-gettext
    flit-scm
  ];

  dependencies = [ django ];
  # needed for npmDeps update
  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Allows superusers to hijack (=login as) and work on behalf of another user";
    homepage = "https://github.com/django-hijack/django-hijack";
    license = lib.licenses.mit;
  };
})
