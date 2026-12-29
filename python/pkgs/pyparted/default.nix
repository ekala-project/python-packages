{
  lib,
  stdenv,
  fetchPypi,
  # build-system
  setuptools,
  buildPythonPackage,
  isPyPy,
  pkgs,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyparted";
  version = "3.13.0";
  pyproject = true;
  disabled = isPyPy;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-RDtZ65rGO4yocJTgI3ZkbhcsfqB1+VXxBYico0hbBv0=";
  };

  build-system = [ setuptools ];

  postPatch = ''
    sed -i -e 's|mke2fs|${pkgs.e2fsprogs}/bin/mke2fs|' tests/baseclass.py
    sed -i -e '
      s|e\.path\.startswith("/tmp/temp-device-")|"temp-device-" in e.path|
    ' tests/test__ped_ped.py
  ''
  + lib.optionalString stdenv.hostPlatform.isi686 ''
    # remove some integers in this test case which overflow on 32bit systems
    sed -i -r -e '/class *UnitGetSizeTestCase/,/^$/{/[0-9]{11}/d}' \
      tests/test__ped_ped.py
  '';

  preConfigure = ''
    PATH="${pkgs.parted}/sbin:$PATH"
  '';

  nativeBuildInputs = [ pkgs.pkg-config ];
  dependencies = [ pkgs.parted ];

  meta = {
    homepage = "https://github.com/dcantrell/pyparted/";
    description = "Python interface for libparted";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
  };
})
