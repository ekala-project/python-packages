{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage (finalAttrs: {
  pname = "mac-alias";
  version = "2.2.4";
  pyproject = true;

  src = fetchPypi {
    pname = "mac_alias";
    inherit (finalAttrs) version;
    hash = "sha256-pQWh0/W3wJGdt7mkm8wNC60ldRiQNCBqwuxyK5rNOZk=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools==84.2.1"' '"setuptools"' \
      --replace-fail '"setuptools_scm==10.3.4"' '"setuptools_scm"'
  '';

  build-system = [
    setuptools
    setuptools-scm
  ];

  # pypi package does not include tests;
  # tests anyway require admin privileges to succeed
  pythonImportsCheck = [ "mac_alias" ];

  meta = {
    homepage = "https://github.com/al45tair/mac_alias";
    description = "Generate or read binary Alias and Bookmark records from Python code";
    mainProgram = "mac_alias";
    longDescription = ''
      mac_alias lets you generate or read binary Alias and Bookmark records from Python code.

      While it is written in pure Python, some OS X specific code is required
      to generate a proper Alias or Bookmark record for a given file,
      so this module currently is not portable to other platforms.
    '';
    license = lib.licenses.mit;
  };
})
