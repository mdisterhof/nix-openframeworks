{ lib
, stdenv
, src
, pkg-config
, cmake
, python3
, glfw
, openal
, freetype
, boost
, poco
, cairo
, libpng
, libjpeg
, glew
}:

stdenv.mkDerivation rec {
  pname = "openframeworks";
  version = "0.12.1";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [
    pkg-config
    cmake
    python3
  ];

  buildInputs = [
    glfw
    openal
    freetype
    boost
    poco
    cairo
    libpng
    libjpeg
    glew
  ];

  # Expose dependencies to downstream consumers
  propagatedBuildInputs = buildInputs;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share"
    cp -r . "$out/share/openframeworks"
    runHook postInstall
  '';

  meta = with lib; {
    description = "Creative coding C++ toolkit";
    homepage = "https://openframeworks.cc";
    license = licenses.mit;
    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    maintainers = with maintainers; [ ];
  };
}
