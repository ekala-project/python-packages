{
  lib,
  buildPythonPackage,
  fetchurl,
  setuptools,
}:

let
  sqliteVersion = "3550000";
  sqliteAmalgamation = fetchurl {
    url = "https://sqlite.org/2026/sqlite-autoconf-${sqliteVersion}.tar.gz";
    hash = "sha256-HZxFaSFcmfjo4cSoqkBaiRBd5FuxzgEKa/up36dASeg=";
  };
in

buildPythonPackage (finalAttrs: {
  pname = "apsw";
  version = "3.55.0.0";
  pyproject = true;

  # https://github.com/rogerbinns/apsw/issues/548
  src = fetchurl {
    url = "https://github.com/rogerbinns/apsw/releases/download/${finalAttrs.version}/apsw-${finalAttrs.version}.tar.gz";
    hash = "sha256-UnKjxIo4AMHo5U5jmDJoWbAhQHGJ188A0p5/o3jvO+g=";
  };

  # apsw requires a SQLite version which is newer than nixpkgs sqlite;
  # use the amalgamation so apsw statically compiles the matching SQLite
  postPatch = ''
    tar xf ${sqliteAmalgamation} --strip-components=1 -C . sqlite-autoconf-${sqliteVersion}/sqlite3.c sqlite-autoconf-${sqliteVersion}/sqlite3.h
  '';

  build-system = [ setuptools ];

  # apsw explicitly doesn't use pytest
  # see https://github.com/rogerbinns/apsw/issues/548#issuecomment-2891633403
  checkPhase = ''
    runHook preCheck
    python -m apsw.tests
    runHook postCheck
  '';

  pythonImportsCheck = [ "apsw" ];

  meta = {
    description = "Python wrapper for the SQLite embedded relational database engine";
    homepage = "https://github.com/rogerbinns/apsw";
    license = lib.licenses.zlib;
  };
})
