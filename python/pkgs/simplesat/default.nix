{
  lib,
  attrs,
  buildPythonPackage,
  fetchFromGitHub,
  fetchpatch,
  okonomiyaki,
  setuptools,
  six,
}:

buildPythonPackage (finalAttrs: {
  pname = "simplesat";
  version = "0.9.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "enthought";
    repo = "sat-solver";
    tag = "v${finalAttrs.version}";
    hash = "sha256-C3AQN999iuckaY9I0RTI8Uj6hrV4UB1XYvua5VG8hHw=";
  };

  patches = [
    # re.Scanner rejects capturing groups since Python 3.15
    # https://github.com/enthought/sat-solver/pull/305
    (fetchpatch {
      url = "https://github.com/enthought/sat-solver/commit/cae79b0c938fc796c37474221e53b6e4fde87d30.patch";
      hash = "sha256-LcxJ6pprKemDaruXiAImJjVKHU77bVBQSg5L9U9pqyQ=";
    })
  ];

  postPatch = ''
    substituteInPlace setup.cfg \
      --replace-fail "version = file: VERSION" "version = ${finalAttrs.version}"
  '';

  build-system = [ setuptools ];

  dependencies = [
    attrs
    okonomiyaki
    six
  ];

  pythonImportsCheck = [ "simplesat" ];

  meta = {
    description = "Prototype for SAT-based dependency handling";
    homepage = "https://github.com/enthought/sat-solver";
    license = lib.licenses.bsd3;
  };
})
