{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  logfury,
  annotated-types,
  certifi,
  hatchling,
  hatch-vcs,
  pytest-lazy-fixtures,
  pytest-mock,
  pytest-timeout,
  pytestCheckHook,
  pythonAtLeast,
  pythonOlder,
  requests,
  responses,
  tenacity,
  tqdm,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "b2sdk";
  version = "2.13.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Backblaze";
    repo = "b2-sdk-python";
    tag = "v${finalAttrs.version}";
    hash = "sha256-eShE07Odhv7cT26tc1EeSa/imAKN47P6HNqKrvebQ1U=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonRelaxDeps = [ "certifi" ];

  dependencies = [
    annotated-types
    certifi
    logfury
    requests
  ]
  ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];

  nativeCheckInputs = [
    pytest-lazy-fixtures
    pytest-mock
    pytest-timeout
    pytestCheckHook
    responses
    tenacity
    tqdm
  ];

  enabledTestPaths = [
    "test/unit"
  ];

  disabledTests = lib.optionals (pythonAtLeast "3.14") [
    # -     'could not be accessed (no permissions to read?)',
    # +     'could not be accessed (broken symlink?)',
    "test_dir_without_exec_permission"
  ];

  pythonImportsCheck = [ "b2sdk" ];

  meta = {
    description = "Client library and utilities for access to B2 Cloud Storage (backblaze)";
    homepage = "https://github.com/Backblaze/b2-sdk-python";
    license = lib.licenses.mit;
  };
})
