{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  hatchling,
  hatch-vcs,
  hatch-fancy-pypi-readme,

  # dependencies
  packaging,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyproject-api";
  version = "1.13.0";
  pyproject = true;

  src = fetchPypi {
    pname = "pyproject_api";
    inherit (finalAttrs) version;
    hash = "sha256-jmsQ74zTKCUo5ypDF0soBY5aLlGAIVkOjv03wUiAxeQ=";
  };

  # python-sbom is not packaged; it only embeds an SBOM into the wheel
  postPatch = ''
    sed -i \
      -e '/"python-sbom\[hatch\]>=0.1.2",/d' \
      -e '/^build.hooks.python-sbom = {}$/d' \
      pyproject.toml
  '';

  build-system = [
    hatchling
    hatch-vcs
    hatch-fancy-pypi-readme
  ];

  # packaging>=26.3 is required, but only 26.2 is available in the package set
  pythonRelaxDeps = [ "packaging" ];

  dependencies = [ packaging ];

  pythonImportsCheck = [ "pyproject_api" ];

  meta = {
    description = "API to interact with the python pyproject.toml based projects";
    homepage = "https://github.com/tox-dev/pyproject-api";
    license = lib.licenses.mit;
  };
})
