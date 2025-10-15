{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.flutter
    pkgs.cmake
    pkgs.ninja
    pkgs.clang
    pkgs.gtk3
  ];
}
