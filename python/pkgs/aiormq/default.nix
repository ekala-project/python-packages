{
  lib,
  buildPythonPackage,
  fetchPypi,
  pamqp,
  uv-build,
  yarl,
}:

buildPythonPackage (finalAttrs: {
  pname = "aiormq";
  version = "7.2.5";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-JQ3Jk4HABOC5w6WKOLD8BFZDOaoeBXQPzzqVeP6BD8I=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "uv_build>=0.12.19,<0.13" uv_build
  '';

  pythonRelaxDeps = [ "pamqp" ];

  build-system = [ uv-build ];

  dependencies = [
    pamqp
    yarl
  ];

  # Tests require running a RabbitMQ server.
  # They rely on having AMQP_URL set or running Docker.

  pythonImportsCheck = [ "aiormq" ];

  meta = {
    description = "AMQP 0.9.1 asynchronous client library";
    homepage = "https://github.com/mosquito/aiormq";
    license = lib.licenses.asl20;
  };
})
