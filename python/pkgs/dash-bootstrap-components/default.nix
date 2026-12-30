{
  lib,
  buildPythonPackage,
  fetchPypi,
  dash,
  hatchling,
}:

buildPythonPackage (finalAttrs: {
  pname = "dash-bootstrap-components";
  version = "2.0.4";
  pyproject = true;

  src = fetchPypi {
    inherit (finalAttrs) version;
    pname = "dash_bootstrap_components";
    hash = "sha256-wyBsCSN3S7xqbdqngiuNmqUyaw08HnzXlcyXUCX+JIQ=";
  };

  build-system = [ hatchling ];

  dependencies = [ dash ];

  # Tests a additional requirements

  pythonImportsCheck = [ "dash_bootstrap_components" ];

  meta = {
    description = "Bootstrap components for Plotly Dash";
    homepage = "https://github.com/facultyai/dash-bootstrap-components";
    license = lib.licenses.asl20;
  };
})
