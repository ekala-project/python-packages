{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pdm-backend,
  anyio,
  sniffio,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "asyncer";
  version = "0.0.20";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "fastapi";
    repo = "asyncer";
    tag = finalAttrs.version;
    hash = "sha256-X7cWXvujMWvn5GIvGbQBBxx8KTQ0UuRnpgoup2jE6XM=";
  };

  build-system = [ pdm-backend ];

  dependencies = [
    anyio
    sniffio
    typing-extensions
  ];
  pythonImportsCheck = [ "asyncer" ];

  meta = {
    description = "Asyncer, async and await, focused on developer experience";
    homepage = "https://github.com/fastapi/asyncer";
    license = lib.licenses.mit;
  };
})
