{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  build,
  cachecontrol,
  cleo,
  dulwich,
  fastjsonschema,
  findpython,
  installer,
  keyring,
  packaging,
  pbs-installer,
  pkginfo,
  platformdirs,
  poetry-core,
  pyproject-hooks,
  requests,
  requests-toolbelt,
  shellingham,
  tomlkit,
  trove-classifiers,
  virtualenv,
  xattr,
}:

buildPythonPackage (finalAttrs: {
  pname = "poetry";
  version = "2.5.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-poetry";
    repo = "poetry";
    tag = finalAttrs.version;
    hash = "sha256-1euysW3jNAUcok4O0+G20j9KMgv5Dc18C+CGUKAKCE4=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    build
    cachecontrol
    cleo
    dulwich
    fastjsonschema
    findpython
    installer
    keyring
    packaging
    pbs-installer
    pkginfo
    platformdirs
    poetry-core
    pyproject-hooks
    requests
    requests-toolbelt
    shellingham
    tomlkit
    trove-classifiers
    virtualenv
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xattr ]
  ++ cachecontrol.optional-dependencies.filecache
  ++ pbs-installer.optional-dependencies.download
  ++ pbs-installer.optional-dependencies.install;

  pythonRelaxDeps = [
    "cachecontrol"
    "findpython"
    "installer"
    "poetry-core"
  ];

  pythonNamespaces = [ "poetry" ];

  makeWrapperArgs = [
    "--unset"
    "PYTHONPATH"
  ];

  meta = {
    description = "Python dependency management and packaging made easy";
    homepage = "https://python-poetry.org/";
    license = lib.licenses.mit;
    mainProgram = "poetry";
  };
})
