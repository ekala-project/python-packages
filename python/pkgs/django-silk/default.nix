{
  lib,
  autopep8,
  buildPythonPackage,
  django,
  fetchFromGitHub,
  # build-system
  setuptools,
  gprof2dot,
  jinja2,
  mock,
  pillow,
  pygments,
  python,
  python-dateutil,
  pytz,
  requests,
  setuptools-scm,
  simplejson,
  sqlparse,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-silk";
  version = "5.6.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-silk";
    tag = finalAttrs.version;
    hash = "sha256-IMJ7xm3LXDmBwXWLqWXlk/V0r9K9arhUqWeDuq4gxaM=";
  };

  build-system = [ setuptools ];

  # "test_time_taken" tests aren't suitable for reproducible execution, but Django's
  # test runner doesn't have an easy way to ignore tests - so instead prevent it from picking
  # them up as tests
  postPatch = ''
    substituteInPlace project/tests/test_silky_profiler.py \
      --replace "def test_time_taken" "def _test_time_taken"
    substituteInPlace setup.py \
      --replace 'use_scm_version=True' 'version="${finalAttrs.version}"'
  '';

  nativeBuildInputs = [ setuptools-scm ];

  buildInputs = [ mock ];

  dependencies = [
    autopep8
    django
    gprof2dot
    jinja2
    pillow
    pygments
    python-dateutil
    pytz
    requests
    simplejson
    sqlparse
  ];
  pythonImportsCheck = [ "silk" ];
  meta = {
    description = "Silky smooth profiling for the Django Framework";
    homepage = "https://github.com/jazzband/django-silk";
    license = lib.licenses.mit;
  };
})
