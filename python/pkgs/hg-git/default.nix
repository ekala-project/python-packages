{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
  dulwich,
  mercurial,
}:

buildPythonPackage (finalAttrs: {
  pname = "hg-git";
  version = "1.3.0";
  pyproject = true;

  src = fetchPypi {
    pname = "hg_git";
    inherit (finalAttrs) version;
    hash = "sha256-Xz/yenGmQuYUTQfGI862t889XK2SS2nTMKQUeXl9feo=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    dulwich
    mercurial
  ];

  pythonImportsCheck = [ "hggit" ];

  meta = {
    description = "Push and pull from a Git server using Mercurial";
    homepage = "https://hg-git.github.io/";
    license = lib.licenses.gpl2Only;
  };
})
