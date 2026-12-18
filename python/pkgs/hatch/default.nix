{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  replaceVars,
  uv,

  # build-system,
  hatch-vcs,
  hatchling,

  # dependencies
  click,
  distro,
  httpx2,
  hyperlink,
  keyring,
  packaging,
  pexpect,
  platformdirs,
  pyproject-hooks,
  python-discovery,
  rich,
  shellingham,
  tomli-w,
  tomlkit,
  userpath,
  virtualenv,
  # python<3.14 only
  pythonOlder,
  backports-zstd,

  # tests

  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "hatch";
  version = "1.18.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pypa";
    repo = "hatch";
    tag = "hatch-v${finalAttrs.version}";
    hash = "sha256-J0brZmPL4rzX/OWYHaBVxKSZNNvz4ZRNl38y2dwFlqI=";
  };

  patches = [
    (replaceVars ./inject-uv-path.patch {
      uv = lib.getExe uv;
    })
  ];

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonRemoveDeps = [
    "uv"
  ];
  pythonRelaxDeps = [
    "virtualenv"
  ];
  dependencies = [
    click
    hatchling
    distro
    httpx2
    hyperlink
    keyring
    packaging
    pexpect
    platformdirs
    pyproject-hooks
    python-discovery
    rich
    shellingham
    tomli-w
    tomlkit
    userpath
    virtualenv
  ]
  ++ lib.optionals (pythonOlder "3.14") [
    backports-zstd
  ];
  passthru = {
    updateScript = nix-update-script {
      extraArgs = [
        "--version-regex"
        "^hatch-v([0-9.]+)$"
      ];
    };
  };

  meta = {
    description = "Modern, extensible Python project manager";
    homepage = "https://hatch.pypa.io/latest/";
    license = lib.licenses.mit;
    mainProgram = "hatch";
  };
})
