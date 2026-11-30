{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  defusedxml,
  django,
  pysaml2,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "djangosaml2";
  version = "1.13.0-1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "IdentityPython";
    repo = "djangosaml2";
    tag = "v${finalAttrs.version}";
    hash = "sha256-QSBHcByVZ6sv9JaacojzR6ThgjRmBDwW7Qvh1CrXFHs=";
  };

  build-system = [ setuptools ];

  dependencies = [
    django
    defusedxml
    pysaml2
  ];

  # Falsely complains that 'defusedxml>=0.4.1 not satisfied by version 0.8.0rc2'
  pythonRelaxDeps = [ "defusedxml" ];

  pythonImportsCheck = [ "djangosaml2" ];

  checkPhase = ''
    runHook preCheck

    python tests/run_tests.py

    runHook postCheck
  '';

  meta = {
    description = "Django SAML2 Service Provider based on pySAML2";
    homepage = "https://github.com/IdentityPython/djangosaml2";
    license = lib.licenses.asl20;
  };
})
