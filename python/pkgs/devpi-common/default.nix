{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
  # dependencies
  lazy,
  requests,
  tomli,
  packaging-legacy,
}:

buildPythonPackage (finalAttrs: {
  pname = "devpi-common";
  version = "7.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "devpi";
    repo = "devpi";
    tag = "client-${finalAttrs.version}";
    hash = "sha256-7uYHkrACVRaSqhCflbN3TrGtAnw7ifdkiiLnuGd8bnw=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools_changelog_shortener",' ""
  '';

  sourceRoot = "${finalAttrs.src.name}/common";

  build-system = [
    setuptools
  ];

  dependencies = [
    packaging-legacy
    lazy
    requests
    tomli
  ];

  pythonImportsCheck = [ "devpi_common" ];

  meta = {
    homepage = "https://github.com/devpi/devpi";
    description = "Utilities jointly used by devpi-server and devpi-client";
    license = lib.licenses.mit;
  };
})
