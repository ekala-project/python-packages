{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  hatch-vcs,
  hatchling,
  # dependencies
  session-info2,
  typing-extensions,
  # optional-dependencies
  # datasets:
  anndata,
  pooch,
  pyyaml,
  tqdm,
  # logging:
  pydantic,
  # rich:
  rich,
  # settings:
  pydantic-settings,
  python-dotenv,
  # sphinx:
  jinja2,
  sphinx,
}:

buildPythonPackage (finalAttrs: {
  pname = "scverse-misc";
  version = "0.1.9";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "scverse";
    repo = "scverse-misc";
    tag = "v${finalAttrs.version}";
    hash = "sha256-dQC8MImAllK7F7xTyOMPWNMBRZebL90Pzdcu358kDPE=";
  };

  build-system = [
    hatch-vcs
    hatchling
  ];

  dependencies = [
    session-info2
    typing-extensions
  ];

  optional-dependencies = {
    datasets = [
      anndata
      pooch
      pyyaml
      tqdm
    ];
    logging = [ pydantic ];
    rich = [ rich ];
    settings = [
      pydantic-settings
      python-dotenv
    ];
    spatialdata = [
      # spatialdata (unpackaged)
    ];
    sphinx = [
      jinja2
      # pydocstring-rs (unpackaged)
      # scverse-doc (unpackaged)
      sphinx
    ];
  };

  pythonImportsCheck = [ "scverse_misc" ];

  meta = {
    description = "Miscellaneous utility code used by scverse packages";
    homepage = "https://github.com/scverse/scverse-misc";
    license = lib.licenses.bsd3;
  };
})
