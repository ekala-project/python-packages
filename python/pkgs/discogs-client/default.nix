{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
  requests,
  oauthlib,
  python-dateutil,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "discogs-client";
  version = "2.10";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "joalla";
    repo = "discogs_client";
    tag = "v${finalAttrs.version}";
    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
  };

  build-system = [ setuptools ];

  dependencies = [
    requests
    oauthlib
    python-dateutil
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "discogs_client" ];

  meta = {
    description = "Unofficial Python API client for Discogs";
    homepage = "https://github.com/joalla/discogs_client";
    license = lib.licenses.bsd2;
  };
})
