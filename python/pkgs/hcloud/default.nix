{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  requests,
  python-dateutil,
}:

buildPythonPackage (finalAttrs: {
  pname = "hcloud";
  version = "2.28.0";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-5bVAIaMBNpgYwp48gemYFQ+CbD8hQ1eq8MjXfilnMjk=";
  };

  build-system = [ setuptools ];

  dependencies = [
    requests
    python-dateutil
  ];

  pythonImportsCheck = [ "hcloud" ];

  meta = {
    description = "Library for the Hetzner Cloud API";
    homepage = "https://github.com/hetznercloud/hcloud-python";
    license = lib.licenses.mit;
  };
})
