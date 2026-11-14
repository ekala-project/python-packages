{
  buildPythonPackage,
  fetchFromGitHub,
  lib,
  uv-build,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "aio-ownet";
  version = "0.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "hacf-fr";
    repo = "aio-ownet";
    tag = "v${finalAttrs.version}";
    hash = "sha256-+RIfCtLQu2OBBlj5Lcd7/iiXMuSlvJq3EcXBaXw4T1I=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"' \
      --replace-fail "uv_build>=0.12.21,<0.13" uv_build
  '';

  build-system = [ uv-build ];

  pythonImportsCheck = [ "aio_ownet" ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  meta = {
    description = "Asynchronous OWFS (owserver network protocol) client library";
    homepage = "https://github.com/hacf-fr/aio-ownet";
    license = lib.licenses.mit;
  };
})
