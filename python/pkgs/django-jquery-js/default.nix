{
  lib,
  buildPythonPackage,
  fetchPypi,
  # build-system
  setuptools,
  django,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-jquery-js";
  version = "3.1.1";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-MI5kcoAfib58Avo9Br6mRwz7yrgofbgMZLEJNxe47qk=";
  };

  build-system = [ setuptools ];

  buildInputs = [ django ];

  pythonImportsCheck = [ "jquery" ];

  meta = {
    description = "jQuery, bundled up so apps can depend upon it";
    homepage = "https://bitbucket.org/tim_heap/django-jquery";
    license = lib.licenses.mit;
  };
})
