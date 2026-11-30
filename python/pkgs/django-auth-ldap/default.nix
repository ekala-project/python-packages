{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # buildtime
  setuptools-scm,
  # runtime
  django,
  python-ldap,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-auth-ldap";
  version = "5.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "django-auth-ldap";
    repo = "django-auth-ldap";
    tag = finalAttrs.version;
    hash = "sha256-d76A9Doup75+DKETQz+rryxax5Gjk7awdHjJmEXgMnc=";
  };

  build-system = [ setuptools-scm ];

  dependencies = [
    django
    python-ldap
  ];

  # Duplicate attributeType: "MSADat2:102"\nslapadd: could not add entry dn="cn={4}msuser,cn=schema,cn=config" (line=1): \xd0\xbe\xff\xff\xff\x7f\n'
  pythonImportsCheck = [ "django_auth_ldap" ];

  meta = {
    description = "Django authentication backend that authenticates against an LDAP service";
    homepage = "https://github.com/django-auth-ldap/django-auth-ldap";
    license = lib.licenses.bsd2;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
