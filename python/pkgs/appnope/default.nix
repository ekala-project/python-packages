{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "appnope";
  version = "1.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "minrk";
    repo = "appnope";
    tag = finalAttrs.version;
    hash = "sha256-saJ68R4zdquTWWT/QuWZk6oQhcx3R+AmVBYt/NmFtyM=";
  };

  build-system = [ hatchling ];

  pythonImportsCheck = [ "appnope" ];

  meta = {
    description = "Disable App Nap on macOS";
    homepage = "https://github.com/minrk/appnope";
    license = lib.licenses.bsd2;
  };
})
