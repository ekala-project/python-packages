{
  buildPythonPackage,
  fetchPypi,
  lib,
  rustPlatform,
}:

buildPythonPackage (finalAttrs: {
  pname = "minify-html";
  version = "0.18.1";

  pyproject = true;

  # Fetching from Pypi, because there is no Cargo.lock in the GitHub repo.
  src = fetchPypi {
    inherit (finalAttrs) version;
    pname = "minify_html";
    hash = "sha256-Q5mFMO9TdwHwA6jpCLdW147/MDyGsEGpWFXikFGLp5w=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "sha256-K0m+rM0dcosAOl5jYdh9CSRrL/Vuk1ATWHPQJbLxvRw=";
  };

  # The sdist's nested .cargo/config makes maturin >= 1.13.0 skip adding
  # `-undefined dynamic_lookup` but cargo never reads it, dropping the flag
  postPatch = ''
    rm -r minify-html-python/.cargo
  '';

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  # PyO3 in this release does not yet support Python 3.15
  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;

  pythonImportsCheck = [ "minify_html" ];

  meta = {
    description = "Extremely fast and smart HTML + JS + CSS minifier";
    homepage = "https://github.com/wilsonzlin/minify-html/tree/master/minify-html-python";
    license = lib.licenses.mit;
  };
})
