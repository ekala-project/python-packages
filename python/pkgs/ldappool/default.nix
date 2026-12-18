{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  pbr,
  python-ldap,
  prettytable,
  six,
}:

buildPythonPackage (finalAttrs: {
  pname = "ldappool";
  version = "3.1.0";
  pyproject = true;

  src = fetchPypi {
    pname = "ldappool";
    inherit (finalAttrs) version;
    hash = "sha256-cBjTwihGEZPnbEbffLkLFAmZ23YK6nwrczCIqa3dX/c=";
  };

  build-system = [
    setuptools
    pbr
  ];

  dependencies = [
    python-ldap
    prettytable
    six
  ];

  pythonImportsCheck = [ "ldappool" ];

  meta = {
    description = "Simple connector pool for python-ldap";
    homepage = "https://opendev.org/openstack/ldappool/";
    license = with lib.licenses; [
      mpl11
      lgpl21Plus
      gpl2Plus
    ];
  };
})
