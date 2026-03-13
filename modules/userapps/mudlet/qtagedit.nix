{
lib,
stdenv,
fetchFromGitHub,
cmake,
qtbase,
}:


stdenv.mkDerivation (finalAttrs: {
  pname = "qt-tags-widget";
  version = "unstable-20225-03-01";

  src = fetchFromGitHub {
    owner = "Mudlet";
    repo = "qt-tags-widget";
    rev = "aa9a487bfd78e0b061f6fb9d55377c664d16f378";
    hash = "sha256-eeGf/EAFtvHKgtvgkBEOFExW6hXXBhu2QLLa06Up2yw=";
  };

  nativeBuildInputs = [
    cmake
  ];

  propagatedBuildInputs = [ qtbase ];
    
  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];

  dontWrapQtApps = true;
})
