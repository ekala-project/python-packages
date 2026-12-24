{
  lib,
  buildPythonPackage,
  pythonOlder,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "audioop-lts";
  version = "0.3.1";
  pyproject = true;

  disabled = pythonOlder "3.13";

  src = fetchFromGitHub {
    owner = "AbstractUmbra";
    repo = "audioop";
    tag = finalAttrs.version;
    hash = "sha256-mP1toIG3ue93IoZpx/D1q7t8N7MooBAaTN0k11uxvp0=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "audioop" ];

  meta = {
    changelog = "https://github.com/AbstractUmbra/audioop/releases/tag/${finalAttrs.version}";
    description = "LTS port of Python's audioop module";
    homepage = "https://github.com/AbstractUmbra/audioop";
    license = lib.licenses.psfl;
  };
})
