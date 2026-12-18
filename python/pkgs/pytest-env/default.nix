{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  hatchling,
  hatch-vcs,
  hatch-fancy-pypi-readme,

  # dependencies
  pytest,
  python-dotenv,
}:

buildPythonPackage (finalAttrs: {
  pname = "pytest-env";
  version = "1.9.1";
  pyproject = true;

  src = fetchPypi {
    pname = "pytest_env";
    inherit (finalAttrs) version;
    hash = "sha256-bqnNWDoXqfr08vWK5xlxhv5pat8jro93LN4N6fi9LaM=";
  };

  # python-sbom is not packaged; it only generates an SBOM during the build
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
      --replace-fail 'build.hooks.python-sbom = {}' ""
  '';

  build-system = [
    hatchling
    hatch-vcs
    hatch-fancy-pypi-readme
  ];

  # python-dotenv 1.2.4 is not yet available; 1.2.3 is compatible
  pythonRelaxDeps = [ "python-dotenv" ];

  dependencies = [
    pytest
    python-dotenv
  ];

  pythonImportsCheck = [ "pytest_env" ];

  meta = {
    description = "Pytest plugin used to set environment variables";
    homepage = "https://github.com/pytest-dev/pytest-env";
    license = lib.licenses.mit;
  };
})
