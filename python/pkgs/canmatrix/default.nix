{
  lib,
  attrs,
  buildPythonPackage,
  click,
  fetchFromGitHub,
  ldfparser,
  lxml,
  openpyxl,
  pyyaml,
  setuptools,
  xlrd,
  xlwt,
}:

buildPythonPackage (finalAttrs: {
  pname = "canmatrix";
  version = "1.3.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ebroecker";
    repo = "canmatrix";
    tag = finalAttrs.version;
    hash = "sha256-jFW/kxZBa5othr0xA3jsvGRStwwKw5+9jwcxAH4jO5g=";
  };

  build-system = [ setuptools ];

  dependencies = [
    attrs
    click
  ];

  optional-dependencies = {
    arxml = [ lxml ];
    fibex = [ lxml ];
    kcd = [ lxml ];
    ldf = [ ldfparser ];
    odx = [ lxml ];
    xls = [
      xlrd
      xlwt
    ];
    xlsx = [ openpyxl ];
    yaml = [ pyyaml ];
  };

  pythonImportsCheck = [ "canmatrix" ];

  meta = {
    description = "Support and convert several CAN (Controller Area Network) database formats";
    homepage = "https://github.com/ebroecker/canmatrix";
    license = lib.licenses.bsd2;
  };
})
