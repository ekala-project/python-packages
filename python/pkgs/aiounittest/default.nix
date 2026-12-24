{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  wrapt,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiounittest";
  version = "1.6.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "kwarunek";
    repo = "aiounittest";
    tag = finalAttrs.version;
    hash = "sha256-TNQz+PLSDjQxeLwaFH/y4jX02Tj95Do8RWevefhHY+Y=";
  };

  build-system = [ setuptools ];

  dependencies = [ wrapt ];

  pythonImportsCheck = [ "aiounittest" ];

  meta = {
    description = "Test asyncio code more easily";
    homepage = "https://github.com/kwarunek/aiounittest";
    license = lib.licenses.mit;
  };
})
