{
  description = "Flutter project with Linux build support";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        appName = "myapp";

        # 📌 1. Panggil Builder untuk membuat Paket Flutter
        flutterApp = pkgs.callPackage ./nix/flutter-package.nix { 
          name = appName; 
          src = ./.; # Menggunakan direktori proyek saat ini sebagai sumber
        };
      in
      {
        # -------------------------------------------------------------
        # 2. Definisikan Packages (untuk 'nix build')
        # -------------------------------------------------------------
        packages = {
          # Paket utama yang berisi hasil build Linux
          ${appName} = flutterApp; 
          
          # ✅ FIX: Menetapkan Paket Default
          defaultPackage = flutterApp; 
        };

        # -------------------------------------------------------------
        # 3. Definisikan Apps (untuk 'nix run')
        # -------------------------------------------------------------
        apps = {
          # Aplikasi yang dapat dijalankan
          ${appName} = {
            type = "app";
            program = "${flutterApp}/bin/${appName}";
          };
          
          # ✅ FIX: Menetapkan Aplikasi Default
          defaultApp = self.apps.${system}.${appName};
        };

        # -------------------------------------------------------------
        # 4. Development Shell (Sudah ada, tetap dipertahankan)
        # -------------------------------------------------------------
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.flutter
            pkgs.cmake
            pkgs.ninja
            pkgs.clang
            pkgs.gtk3
            # Tambahkan makeWrapper untuk memastikan biner dapat dijalankan dengan benar
            pkgs.makeWrapper
          ];
        };
      });
}