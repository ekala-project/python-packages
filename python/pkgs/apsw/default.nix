{
  lib,
  buildPythonPackage,
  fetchurl,
  setuptools,
}:

let
  sqliteVersion = "3540100";
  sqliteAmalgamation = fetchurl {
    url = "https://sqlite.org/2026/sqlite-autoconf-${sqliteVersion}.tar.gz";
    hash = "sha256-km740+q5P79uBgEZASc+7AdrJVlKThza3VDJh/T21k4=";
  };
in

buildPythonPackage (finalAttrs: {
  pname = "apsw";
  version = "3.54.1.0";
  pyproject = true;

  # https://github.com/rogerbinns/apsw/issues/548
  src = fetchurl {
    url = "https://github.com/rogerbinns/apsw/releases/download/${finalAttrs.version}/apsw-${finalAttrs.version}.tar.gz";
    hash = "sha256-BDdfCM8d+AlJ7reZIK0c3eCOYXp/0+VEKkUk7xw/Lsg=";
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
