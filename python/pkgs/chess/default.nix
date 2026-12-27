{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "chess";
  version = "2.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "niklasf";
    repo = "python-${finalAttrs.pname}";
    tag = "v${finalAttrs.version}";
    hash = "sha256-eD1Xu3Mazk3HPUzpTfD6PKd9C0PtJ1AUWD90/iResYw=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "chess" ];

  meta = {
    description = "Chess library with move generation, move validation, and support for common formats";
    homepage = "https://github.com/niklasf/python-chess";
    changelog = "https://github.com/niklasf/python-chess/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
    license = lib.licenses.gpl3Plus;
  };
})
