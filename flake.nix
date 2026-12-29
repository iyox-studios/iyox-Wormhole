{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };
  outputs = inputs @ {
    flake-parts,
    rust-overlay,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];
      perSystem = {
        system,
        pkgs,
        self',
        lib,
        ...
      }: let
        ndkVersion = "28.2.13676358";
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          buildToolsVersions = ["37.0.0" "36.0.0" "35.0.0"];
          platformVersions = ["37" "36" "35" "34"];
          abiVersions = ["armeabi-v7a" "arm64-v8a" "x86" "x86_64"];
          includeNDK = true;
          ndkVersions = [ndkVersion];
          toolsVersion = "26.1.1";
          platformToolsVersion = "37.0.3";

          cmakeVersions = ["3.22.1"];
        };
        androidSdk = androidComposition.androidsdk;

        gradle = pkgs.gradle_9;

        rustToolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust/rust-toolchain.toml;
        rustLib = rustToolchain.override {
          extensions = ["rust-src"];
        };
      in {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
          overlays = [
            (import rust-overlay)
          ];
        };
        devShells.default = with pkgs;
          mkShell {
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
            ANDROID_NDK_ROOT = "${androidSdk}/libexec/android-sdk/ndk/${ndkVersion}";
            FLUTTER_SDK = "${pkgs.flutter}";
            JAVA_HOME = "${pkgs.jdk.home}";
            RUST_SRC_PATH = "${rustLib}/lib/rustlib/src/rust/library";
            buildInputs = [
              flutter
              androidSdk
              jdk
              yq
              just
              gradle

              # Rust
              rustToolchain
              flutter_rust_bridge_codegen
              cargo-expand

              fastlane
            ];
          };

        formatter = pkgs.alejandra;
      };
    };
}
