{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  bidict,
  dbus-fast,
  immutabledict,
  packaging,
  typing-extensions,
}:

buildPythonPackage (finalAttrs: {
  pname = "desktop-notifier";
  version = "6.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "SamSchott";
    repo = "desktop-notifier";
    tag = "v${finalAttrs.version}";
    hash = "sha256-b4y3o49eWqynhf3+dyWOzsBkg0ukJf1BQZ+bVRigCkk=";
  };

  build-system = [ setuptools ];

  dependencies = [
    bidict
    immutabledict
    packaging
    typing-extensions
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ dbus-fast ];
  # no tests available, do the imports check instead
  pythonImportsCheck = [ "desktop_notifier" ];

  meta = {
    description = "Python library for cross-platform desktop notifications";
    homepage = "https://github.com/samschott/desktop-notifier";
    license = lib.licenses.mit;
  };
})
