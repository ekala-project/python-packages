{
  lib,
  aiormq,
  buildPythonPackage,
  fetchFromGitHub,
  uv-build,
  yarl,
}:

buildPythonPackage (finalAttrs: {
  pname = "aio-pika";
  version = "10.2.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mosquito";
    repo = "aio-pika";
    tag = finalAttrs.version;
    hash = "sha256-UGYyx6Uu1eLBWEIAzwsS3DvPpcJ5DHWaHKlNpr+qq+Q=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.9.26,<0.12" uv_build
  '';

  # aio-pika 10.x requires aiormq>=7.2.4; aiormq is still at 6.x here.
  pythonRelaxDeps = [ "aiormq" ];

  build-system = [ uv-build ];

  dependencies = [
    aiormq
    yarl
  ];

  # Tests require running a RabbitMQ server.
  # They rely on having AMQP_URL set or running Docker.

  pythonImportsCheck = [ "aio_pika" ];

  meta = {
    description = "AMQP 0.9 client designed for asyncio and humans";
    homepage = "https://github.com/mosquito/aio-pika";
    license = lib.licenses.asl20;
  };
})
