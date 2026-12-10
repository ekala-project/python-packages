{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatch-vcs,
  hatchling,
  pcpp,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "cxxheaderparser";
  version = "2.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "robotpy";
    repo = "cxxheaderparser";
    tag = finalAttrs.version;
    hash = "sha256-N21KZNROHFhg6ulJQyob38pFHbLssJIlbe2scr6LT0w=";
  };

  postPatch = ''
    # version.py is generated based on latest git tag
    echo "__version__ = '${finalAttrs.version}'" > cxxheaderparser/version.py
  '';

  build-system = [
    hatch-vcs
    hatchling
  ];

  nativeCheckInputs = [
    pcpp
    pytestCheckHook
  ];

  pythonImportsCheck = [ "cxxheaderparser" ];

  meta = {
    description = "Modern pure Python C++ header parser";
    homepage = "https://github.com/robotpy/cxxheaderparser";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.unix;
  };
})
