{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,

  # dependencies
  icalendar,
  pandas,
  shapely,
}:

buildPythonPackage (finalAttrs: {
  pname = "bokeh-sampledata";
  version = "2026.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "bokeh";
    repo = "bokeh_sampledata";
    tag = finalAttrs.version;
    hash = "sha256-u/3E2KXSXKiYtf/EI02kGX/a6a5DmbeUtwXc8b+yWg8=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail ', "setuptools-git-versioning"' "" \
      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
  '';

  build-system = [
    setuptools
  ];

  dependencies = [
    icalendar
    pandas
    shapely
  ];

  pythonImportsCheck = [
    "bokeh_sampledata"
  ];

  meta = {
    description = "Sample datasets for Bokeh examples";
    homepage = "https://pypi.org/project/bokeh-sampledata";
    license = lib.licenses.bsd3;
  };
})
