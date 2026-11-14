{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  beautifulsoup4,
  deprecated,
  jmespath,
  lxml,
  oauthlib,
  requests,
  requests-kerberos,
  requests-oauthlib,
  six,
  typing-extensions,
  setuptools,
}:

buildPythonPackage (finalAttrs: {
  pname = "atlassian-python-api";
  version = "5.0.5";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "atlassian-api";
    repo = "atlassian-python-api";
    tag = finalAttrs.version;
    hash = "sha256-U3QsKYYkEBR5JAkeCns0me2EnHvzjkdUOtz1BTkk2NE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    beautifulsoup4
    deprecated
    jmespath
    lxml
    oauthlib
    requests
    requests-kerberos
    requests-oauthlib
    six
    typing-extensions
  ];
  pythonImportsCheck = [ "atlassian" ];

  meta = {
    description = "Python Atlassian REST API Wrapper";
    homepage = "https://github.com/atlassian-api/atlassian-python-api";
    license = lib.licenses.asl20;
  };
})
