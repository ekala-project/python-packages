{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  fonttools,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "arabic-reshaper";
  version = "3.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mpcabd";
    repo = "python-arabic-reshaper";
    tag = "v${finalAttrs.version}";
    hash = "sha256-IyxhwJOpTzOHK70DaZbEcpF6r/YesZt9cJsC2J2XV7Q=";
  };

  build-system = [ hatchling ];

  optional-dependencies = {
    with-fonttools = [ fonttools ];
  };

  pythonImportsCheck = [ "arabic_reshaper" ];

  meta = {
    description = "Reconstruct Arabic sentences to be used in applications that don't support Arabic";
    homepage = "https://github.com/mpcabd/python-arabic-reshaper";
    license = lib.licenses.mit;
  };
})
