{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  django,
  pytest-cov-stub,
  pytest-django,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-tree-queries";
  version = "0.30.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "feincms";
    repo = "django-tree-queries";
    tag = finalAttrs.version;
    hash = "sha256-Bo5S5ceSYPmKU+iNqz17zCrDy61fIRm+VLPZguEXUP4=";
  };

  build-system = [
    hatchling
  ];

  nativeCheckInputs = [
    django
    pytest-cov-stub
    pytest-django
    pytestCheckHook
  ];

  preCheck = ''
    pushd tests
    export DJANGO_SETTINGS_MODULE=testapp.settings
  '';

  postCheck = ''
    popd
  '';

  pythonImportsCheck = [
    "tree_queries"
  ];

  meta = {
    description = "Adjacency-list trees for Django using recursive common table expressions. Supports PostgreSQL, sqlite, MySQL and MariaDB";
    homepage = "https://github.com/feincms/django-tree-queries";
    license = lib.licenses.bsd3;
  };
})
