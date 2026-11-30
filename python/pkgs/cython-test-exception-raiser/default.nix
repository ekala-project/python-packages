{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  cython,
  setuptools,
  wheel,
}:

buildPythonPackage (finalAttrs: {
  pname = "cython-test-exception-raiser";
  version = "26.4.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "twisted";
    repo = "cython-test-exception-raiser";
    tag = finalAttrs.version;
    hash = "sha256-TYgb8ZtEcXsVYgspK336H3WaZAYivTMcpvLAY/CEkkA=";
  };

  # Cython 3.3 requires the Python Limited API version to be 3.9 or greater
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail '0x03080000),' '0x03090000),' \
      --replace-fail '"cp38"' '"cp39"'
  '';

  nativeBuildInputs = [
    cython
    setuptools
    wheel
  ];

  pythonImportsCheck = [ "cython_test_exception_raiser" ];

  meta = {
    description = "Testing only. A cython simple extension which is used as helper for twisted/twisted Failure tests";
    homepage = "https://github.com/twisted/cython-test-exception-raiser";
    license = with lib.licenses; [
      publicDomain
      mit
    ];
  };
})
