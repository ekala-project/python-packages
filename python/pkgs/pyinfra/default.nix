{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  hatchling,
  uv-dynamic-versioning,
  # dependencies
  cyclopts,
  distro,
  gevent,
  jinja2,
  packaging,
  paramiko,
  pydantic,
  python-dateutil,
  rich,
  typeguard,
  types-paramiko,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyinfra";
  version = "3.12.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "pyinfra-dev";
    repo = "pyinfra";
    tag = "v${finalAttrs.version}";
    hash = "sha256-8ZrFt+RflbLr7UhZqmsqOQBInQBJU1Mz0hCN5pyvFT8=";
  };

  build-system = [
    hatchling
    uv-dynamic-versioning
  ];

  dependencies = [
    cyclopts
    distro
    gevent
    jinja2
    packaging
    paramiko
    pydantic
    python-dateutil
    rich
    typeguard
    types-paramiko
    typing-extensions
  ];

  pythonImportsCheck = [ "pyinfra" ];

  meta = {
    description = "Python-based infrastructure automation";
    homepage = "https://pyinfra.com";
    downloadPage = "https://pyinfra.com/Fizzadar/pyinfra/releases";
    license = lib.licenses.mit;
    mainProgram = "pyinfra";
  };
})
