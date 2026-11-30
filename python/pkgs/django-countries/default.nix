{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  uv-build,
  # dependencies
  asgiref,
  typing-extensions,
  # tests
  django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-countries";
  version = "9.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "SmileyChris";
    repo = "django-countries";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LR6mD3i/1e6c3DXqBgKqv2BhR0VbXzyskGHkPSXD3Gg=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.9.6,<0.10.0" uv_build
  '';

  build-system = [ uv-build ];

  dependencies = [
    asgiref
    typing-extensions
  ];

  meta = {
    description = "Provides a country field for Django models";
    homepage = "https://github.com/SmileyChris/django-countries";
    license = lib.licenses.mit;
  };
})
