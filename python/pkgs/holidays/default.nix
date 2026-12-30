{
  lib,
  buildPythonPackage,
  chameleon,
  fetchFromGitHub,
  gitpython,
  importlib-metadata,
  lingva,
  numpy,
  polib,
  pytest-cov-stub,
  python-dateutil,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "holidays";
  version = "0.111";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "vacanza";
    repo = "python-holidays";
    tag = "v${finalAttrs.version}";
    hash = "sha256-iRRS3zCxBx6UVNFWdRcOC3ncfB7k1Dod4qNv4QJREEk=";
  };

  build-system = [
    setuptools

    # l10n
    lingva
    chameleon
    gitpython
    polib
  ];

  postPatch = ''
    patchShebangs scripts/l10n/*.py

    substituteInPlace holidays/version.py \
      --replace-fail 'version("holidays")' '"${finalAttrs.version}"'
  '';

  preBuild = ''
    # make l10n
    ./scripts/l10n/generate_po_files.py
    ./scripts/l10n/generate_mo_files.py
  '';

  dependencies = [ python-dateutil ];
  pythonImportsCheck = [ "holidays" ];

  meta = {
    description = "Generate and work with holidays in Python";
    homepage = "https://github.com/vacanza/python-holidays";
    license = lib.licenses.mit;
  };
})
