{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  hatch-vcs,
  hatchling,
  # dependencies
  array-api-compat,
  h5py,
  legacy-api-wrap,
  natsort,
  numpy,
  packaging,
  pandas,
  pydantic,
  scipy,
  scverse-misc,
  typing-extensions,
  zarr,
}:

buildPythonPackage (finalAttrs: {
  pname = "anndata";
  version = "0.14.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "scverse";
    repo = "anndata";
    tag = finalAttrs.version;
    hash = "sha256-hUL0x8bWv9Bgn7odxAWFfzfF0Arnor9N9LHlW50QVd8=";
  };

  build-system = [
    hatch-vcs
    hatchling
  ];

  dependencies = [
    array-api-compat
    h5py
    legacy-api-wrap
    natsort
    numpy
    packaging
    pandas
    pydantic
    scipy
    scverse-misc
    typing-extensions
    zarr
  ]
  ++ scverse-misc.optional-dependencies.settings;
  pythonImportsCheck = [ "anndata" ];

  # Optionally disable pytest-xdist to make it easier to debug the test suite.
  # fail when running without pytest-xdist ("worker_id not found").
  # pytestFlags = [ "-oaddopts=" ];

  meta = {
    description = "Python package for handling annotated data matrices in memory and on disk";
    homepage = "https://anndata.readthedocs.io/";
    license = lib.licenses.bsd3;
  };
})
