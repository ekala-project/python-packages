{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  cython,
  setuptools,

  # nativeBuildInputs
  pkg-config,

  # buildInputs
  ffmpeg,

  # dependencies

  fetchurl,
  linkFarm,
  numpy,
  pillow,
}:

buildPythonPackage (finalAttrs: {
  pname = "av";
  version = "19.1.0";
  pyproject = true;

  # The GitHub source requires nimtocy to generate the Cython sources;
  # the sdist ships them pre-generated.
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-rTtdKGcMH+HqjUdU9yPtmgV0j8iC/xr0FFXJx25iYrg=";
  };

  build-system = [
    cython
    setuptools
  ];

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ ffmpeg.headless ];

  preCheck =
    let
      # Update with `./update-test-samples.bash` if necessary.
      testSamples = linkFarm "pyav-test-samples" (
        lib.mapAttrs (_: fetchurl) (lib.importTOML ./test-samples.toml)
      );
    in
    ''
      # ensure we import the built version
      rm -r av
      ln -s ${testSamples} tests/assets
    '';
  pythonImportsCheck = [
    "av"
    "av.audio"
    "av.buffer"
    "av.codec"
    "av.container"
    "av._core"
    "av.datasets"
    "av.dictionary"
    "av.error"
    "av.filter"
    "av.format"
    "av.frame"
    "av.logging"
    "av.packet"
    "av.plane"
    "av.stream"
    "av.subtitles"
    "av.utils"
    "av.video"
  ];

  meta = {
    description = "Pythonic bindings for FFmpeg";
    mainProgram = "pyav";
    homepage = "https://github.com/PyAV-Org/PyAV";
    license = lib.licenses.bsd2;
  };
})
