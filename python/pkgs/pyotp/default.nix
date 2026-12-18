{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-vcs,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyotp";
  version = "2.12.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-PsO47KUNvW1iMY8SRJ6if7KJxvONxLn2ni6q7he34hU=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  pythonImportsCheck = [ "pyotp" ];

  meta = {
    homepage = "https://github.com/pyauth/pyotp";
    description = "Python One Time Password Library";
    license = lib.licenses.mit;
  };
})
