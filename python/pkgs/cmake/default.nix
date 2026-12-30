{
  lib,
  buildPythonPackage,
  flit-core,
  pkgs,
}:

let
  cmake-bin = pkgs.cmake;
in
buildPythonPackage {
  pname = "cmake";
  inherit (cmake-bin) version;
  pyproject = true;

  src = ./stub;

  postUnpack = ''
    substituteInPlace "$sourceRoot/pyproject.toml" \
      --subst-var version

    substituteInPlace "$sourceRoot/cmake/__init__.py" \
      --subst-var version \
      --subst-var-by CMAKE_BIN_DIR "${cmake-bin}/bin"
  '';

  inherit (cmake-bin) setupHooks;

  nativeBuildInputs = [ flit-core ];

  pythonImportsCheck = [ "cmake" ];

  passthru = {
    inherit (pkgs.cmake) configurePhaseHook;
  };

  meta = {
    description = "CMake is an open-source, cross-platform family of tools designed to build, test and package software";
    longDescription = ''
      This is a stub of the cmake package on PyPI that uses the cmake program
      provided by nixpkgs instead of downloading cmake from the web.
    '';
    homepage = "https://github.com/scikit-build/cmake-python-distributions";
    license = lib.licenses.asl20;
  };
}
