{
  lib,
  buildPythonPackage,
  django,
  djangorestframework,
  fetchFromGitHub,
  python,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-taggit";
  version = "7.0.0-2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-taggit";
    tag = finalAttrs.version;
    hash = "sha256-6b3qdRKzNxkEQlXxkzd7QQ9lwYAyJJ2b2NGkiP8YEik=";
  };

  build-system = [ setuptools ];

  buildInputs = [ django ];
  pythonImportsCheck = [ "taggit" ];

  checkPhase = ''
    # prove we're running tests against installed package, not build dir
    rm -r taggit
    # Replace directory of locale
    substituteInPlace tests/test_utils.py \
      --replace-fail 'os.path.dirname(__file__), ".."' "\"$out/lib/python${lib.versions.majorMinor python.version}/site-packages/\""
    ${python.interpreter} -m django test --settings=tests.settings
  '';

  meta = {
    description = "Simple tagging for django";
    homepage = "https://github.com/jazzband/django-taggit";
    license = lib.licenses.bsd3;
  };
})
