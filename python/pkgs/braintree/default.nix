{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  requests,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "braintree";
  version = "4.48.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "braintree";
    repo = "braintree_python";
    tag = finalAttrs.version;
    hash = "sha256-lr8+xaGnEAZnuLwFQLK6mIZTy84HSGldd9b8hLE64hM=";
  };

  build-system = [ setuptools ];

  dependencies = [ requests ];
  pythonImportsCheck = [ "braintree" ];

  # Most integration tests require a running Braintree gateway.
  meta = {
    description = "Python library for integration with Braintree";
    homepage = "https://github.com/braintree/braintree_python";
    license = lib.licenses.mit;
  };
})
