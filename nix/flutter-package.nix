# nix/flutter-package.nix
{ stdenv, lib, src, name, flutter, cmake, ninja, makeWrapper, ... }:

stdenv.mkDerivation rec {
  inherit name src;
  version = "0.1.0";

  # Dependensi yang dibutuhkan selama proses build
  nativeBuildInputs = [ flutter cmake ninja makeWrapper ];
  
  # Dependensi runtime (biasanya GTK untuk aplikasi desktop Linux)
  buildInputs = [ ]; 

  buildPhase = ''
    echo "Building Flutter $name for Linux..."
    
    # Konfigurasi dan Build
    flutter build linux
    
    # Lokasi biner yang dihasilkan
    export BUILD_DIR=build/linux/x64/release/bundle
  '';

  installPhase = ''
    echo "Installing $name..."
    mkdir -p $out/bin $out/lib
    
    # Copy seluruh folder bundle ke $out/lib
    cp -r $BUILD_DIR/* $out/lib
    
    # 📌 Buat wrapper di $out/bin agar aplikasi bisa dipanggil langsung
    makeWrapper $out/lib/${name} $out/bin/${name} \
      --prefix PATH : $out/lib 
  '';
}
