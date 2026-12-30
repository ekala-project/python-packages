{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools_80,
  setuptools-scm,
  tzlocal,
}:

buildPythonPackage (finalAttrs: {
  pname = "apscheduler";
  version = "3.11.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "agronholm";
    repo = "apscheduler";
    tag = finalAttrs.version;
    hash = "sha256-tAMSQ3OtskTszxa96fs2kVjDn6yj4XrPoTB6OjBFv8w=";
  };

  postPatch = ''
    sed -i "/addopts/d" pyproject.toml
  '';

  build-system = [
    setuptools_80
    setuptools-scm
  ];

  dependencies = [
    tzlocal
  ];

  passthru.ekapkgs-update = {
    # 4.x is a rewrite (only pre-releases so far); django-apscheduler and
    # flask-apscheduler require <4, so stay on the 3.x line.
    semver-strategy = "minor";
    include-prereleases = false;
  };

  pythonImportsCheck = [ "apscheduler" ];

  meta = {
    description = "Library that lets you schedule your Python code to be executed";
    homepage = "https://github.com/agronholm/apscheduler";
    license = lib.licenses.mit;
  };
})
