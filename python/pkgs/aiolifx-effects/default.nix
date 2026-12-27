{
  lib,
  fetchPypi,
  # build-system
  setuptools,
  buildPythonPackage,
  aiolifx,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiolifx-effects";
  version = "0.4.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) version;
    pname = "aiolifx_effects";
    hash = "sha256-BVAy5knNcWWnTdQTCPBMn59rP5U6or1mrMj3uzvIRGI=";
  };

  build-system = [ setuptools ];

  dependencies = [ aiolifx ];

  # tests are not implemented

  pythonImportsCheck = [ "aiolifx_effects" ];

  meta = {
    description = "Light effects (pulse, colorloop ...) for LIFX lights running on aiolifx";
    homepage = "https://github.com/amelchio/aiolifx_effects";
    license = lib.licenses.mit;
  };
})
