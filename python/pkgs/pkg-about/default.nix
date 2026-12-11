{
  lib,
  buildPythonPackage,
  fetchPypi,
  build,
  importlib-metadata,
  setuptools,
  packaging,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "pkg-about";
  version = "2.5.2";
  pyproject = true;

  src = fetchPypi {
    pname = "pkg_about";
    inherit (finalAttrs) version;
    hash = "sha256-fAIeOGKHbqeGJLu+cW4oCIBPDgpJy5lXC3D4Kbw7Ia0=";
  };

  # Unnecessarily requires the newest versions available for these
  postPatch = ''
    sed -i 's/"setuptools>=[^"]*"/"setuptools>=${setuptools.version}"/' pyproject.toml
    sed -i 's/"packaging>=[^"]*"/"packaging>=${packaging.version}"/' pyproject.toml
    sed -i 's/"build>=[^"]*"/"build>=${build.version}"/' pyproject.toml
  '';

  build-system = [
    packaging
    setuptools
  ];

  dependencies = [
    build
    importlib-metadata
    packaging
    typing-extensions
  ];

  # Tries and fails to install itself via pip
  pythonImportsCheck = [ "pkg_about" ];

  meta = {
    description = "Python metadata sharing at runtime";
    homepage = "https://github.com/karpierz/pkg_about/";
    license = lib.licenses.zlib;
  };
})
