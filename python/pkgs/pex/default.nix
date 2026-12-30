{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:
buildPythonPackage (finalAttrs: {
  pname = "pex";
  version = "2.109.6";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-mamXTMwTBmkFkZ7n3UWEVxFWVbsc0YxvjijDMKQDhcY=";
  };

  # uv is only used to export the embedded pylock.toml, which the sdist already ships
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'requires = ["setuptools", "uv"]' 'requires = ["setuptools"]'
    sed -i '/^command = \[/,/^\]/c path = "pylock.toml"' pyproject.toml
  '';

  # The sdist ships the Windows uv-trampoline stubs; seed pex's stub cache with
  # them so the build backend does not try to download them into the wheel.
  preBuild = ''
    export _PEX_CACHE_WINDOWS_STUBS_DIR=$TMPDIR/pex-windows-stubs
    for stub in pex/windows/stubs/*.exe; do
      mkdir -p "$_PEX_CACHE_WINDOWS_STUBS_DIR/$(basename "$stub")"
      cp "$stub" "$_PEX_CACHE_WINDOWS_STUBS_DIR/$(basename "$stub")/stub.exe"
    done
  '';

  build-system = [ setuptools ];

  # A few more dependencies I don't want to handle right now...

  pythonImportsCheck = [ "pex" ];

  meta = {
    description = "Python library and tool for generating .pex (Python EXecutable) files";
    homepage = "https://github.com/pantsbuild/pex";
    license = lib.licenses.asl20;
  };
})
