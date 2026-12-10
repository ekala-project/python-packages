{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  pytz,
}:

buildPythonPackage (finalAttrs: {
  pname = "ciso8601";
  version = "2.4.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "closeio";
    repo = "ciso8601";
    tag = "v${finalAttrs.version}";
    hash = "sha256-h2hgzzjnUw+LiHXlONAiy/gG+7nP+Ci2Unhi4pA8Wqw=";
  };

  build-system = [ setuptools ];
  pythonImportsCheck = [ "ciso8601" ];

  meta = {
    description = "Fast ISO8601 date time parser for Python written in C";
    homepage = "https://github.com/closeio/ciso8601";
    license = lib.licenses.mit;
  };
})
