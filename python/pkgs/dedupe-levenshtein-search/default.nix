{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  setuptools,

  # tests
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "dedupe-levenshtein-search";
  version = "1.4.5ci";
  pyproject = true;

  # NOTE: This is a fork of mattandahalfew/Levenshtein_search created for MIT licensing.
  # TODO: Evaluate if upstream version could be used instead.
  src = fetchFromGitHub {
    owner = "dedupeio";
    repo = "Levenshtein_search";
    tag = "v${finalAttrs.version}";
    hash = "sha256-VwGEcYQFtz+oYsV5vSCu28DSXDLfaE9+cf1GCdHni9s=";
  };

  build-system = [
    setuptools
  ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  pythonImportsCheck = [
    "Levenshtein_search"
  ];

  meta = {
    description = "Search through documents for approximately matching strings using Levenshtein distance";
    homepage = "https://github.com/dedupeio/Levenshtein_search";
    license = lib.licenses.mit;
  };
})
