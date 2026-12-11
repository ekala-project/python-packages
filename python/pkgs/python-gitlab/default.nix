{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  requests,
  requests-toolbelt,
}:

buildPythonPackage (finalAttrs: {
  pname = "python-gitlab";
  version = "9.0.1";
  pyproject = true;

  src = fetchPypi {
    pname = "python_gitlab";
    inherit (finalAttrs) version;
    hash = "sha256-5JTTtyfPbKSjmOZbcSK4Z8dpu9LQoq5dy+MzFRHFjII=";
  };

  build-system = [ setuptools ];

  dependencies = [
    requests
    requests-toolbelt
  ];

  pythonImportsCheck = [ "gitlab" ];

  meta = {
    description = "Interact with GitLab API";
    homepage = "https://github.com/python-gitlab/python-gitlab";
    license = lib.licenses.lgpl3Only;
  };
})
