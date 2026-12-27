{
  beartype,
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  setuptools,
  rich,
  typing-extensions,
}:
buildPythonPackage (finalAttrs: {
  pname = "corallium";
  version = "2.4.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "KyleKing";
    repo = "corallium";
    tag = finalAttrs.version;
    hash = "sha256-go327Z+80YnuQM1R3hyC/URx2zUA9rDkz2hboiHsM1s=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'requires = ["uv_build>=0.9.26,<2.0"]' 'requires = ["setuptools"]' \
      --replace-fail 'build-backend = "uv_build"' 'build-backend = "setuptools.build_meta"'
  '';

  build-system = [
    setuptools
  ];

  dependencies = [
    beartype
    rich
    typing-extensions
  ];

  meta = {
    description = "Shared functionality for calcipy-ecosystem";
    homepage = "https://corallium.kyleking.me";
    license = lib.licenses.mit;
  };
})
