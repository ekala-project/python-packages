{
  lib,
  bson,
  buildPythonPackage,
  django,
  django-picklefield,
  fetchFromGitHub,
  uv-build,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-q2";
  version = "1.11.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-q2";
    repo = "django-q2";
    tag = "v${finalAttrs.version}";
    hash = "sha256-GiheD09kKNhD2bhf/DTf7xTTQ9CSs1DbCiQ1bySpl+c=";
  };

  build-system = [
    uv-build
  ];

  dependencies = [
    bson # required for mongodb but undocumented
    django
    django-picklefield
  ];

  pythonImportsCheck = [ "django_q" ];

  env = {
    MONGO_HOST = "127.0.0.1";
    REDIS_HOST = "127.0.0.1";
  };

  meta = {
    description = "Multiprocessing distributed task queue for Django based on Django-Q";
    homepage = "https://github.com/django-q2/django-q2";
    license = lib.licenses.mit;
  };
})
