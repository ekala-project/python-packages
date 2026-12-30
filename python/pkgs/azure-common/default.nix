{
  lib,
  buildPythonPackage,
  fetchPypi,
  isPyPy,
  setuptools,
  python,
  isPy3k,
}:

buildPythonPackage (finalAttrs: {
  version = "1.1.28";
  pyproject = true;
  pname = "azure-common";
  disabled = isPyPy;

  src = fetchPypi {
    inherit (finalAttrs) pname version;
    extension = "zip";
    hash = "sha256-SsDNMhTja2obakQmhnIqXYzESWA6qDPz8PQL2oNnBKM=";
  };

  build-system = [ setuptools ];

  dependencies = lib.optionals (!isPy3k) [ setuptools ];

  postInstall = lib.optionalString (!isPy3k) ''
    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/${python.sitePackages}"/azure/__init__.py
  '';

  passthru.ekapkgs-update.include-prereleases = true;

  meta = {
    description = "This is the Microsoft Azure common code";
    homepage = "https://github.com/Azure/azure-sdk-for-python";
    license = lib.licenses.mit;
  };
})
