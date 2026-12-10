{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,

  static ? stdenv.hostPlatform.isStatic,
  snappySupport ? false,

  lz4,
  snappy,
  zlib,
  zstd,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "c-blosc";
  version = "1.21.7";

  src = fetchFromGitHub {
    owner = "Blosc";
    repo = "c-blosc";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-EPPru6Y2QPElIuXIx5Rricgi2Gbk50O940WKWxJMUUE=";
  };

  # https://github.com/NixOS/nixpkgs/issues/144170
  postPatch = ''
    sed -i -E \
      -e '/^libdir[=]/clibdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
      -e '/^includedir[=]/cincludedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@' \
      blosc.pc.in
  '';

  nativeBuildInputs = [
    cmake
    cmake.configurePhaseHook
  ];

  buildInputs = [
    lz4
    zlib
    zstd
  ]
  ++ lib.optional snappySupport snappy;

  cmakeFlags = [
    "-DBUILD_STATIC=${if static then "ON" else "OFF"}"
    "-DBUILD_SHARED=${if static then "OFF" else "ON"}"

    "-DPREFER_EXTERNAL_LZ4=ON"
    "-DPREFER_EXTERNAL_ZLIB=ON"
    "-DPREFER_EXTERNAL_ZSTD=ON"

    "-DBUILD_EXAMPLES=OFF"
    "-DBUILD_BENCHMARKS=OFF"
    "-DBUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
  ]
  ++ lib.optional snappySupport "-DDEACTIVATE_SNAPPY=OFF";

  doCheck = !static;

  meta = {
    description = "Blocking, shuffling and loss-less compression library";
    homepage = "https://www.blosc.org";
    pkgConfigModules = [ "blosc" ];
    license = lib.licenses.bsd3;
    platforms = lib.platforms.all;
  };
})
