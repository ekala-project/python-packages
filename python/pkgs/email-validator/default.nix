{
  lib,
  buildPythonPackage,
  dnspython,
  fetchPypi,
  # build-system
  setuptools,
  idna,
}:

buildPythonPackage (finalAttrs: {
  pname = "email-validator";
  version = "2.4.0";
  pyproject = true;

  src = fetchPypi {
    pname = "email_validator";
    inherit (finalAttrs) version;
    hash = "sha256-vkh7xQvDvYMqmFFaVaFWSdm+wG2VT6F4ZjGQcUtsTuE=";
  };

  build-system = [ setuptools ];

  dependencies = [
    dnspython
    idna
  ];

  pythonImportsCheck = [ "email_validator" ];

  meta = {
    description = "Email syntax and deliverability validation library";
    mainProgram = "email_validator";
    homepage = "https://github.com/JoshData/python-email-validator";
    license = lib.licenses.cc0;
  };
})
