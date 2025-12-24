{pkgs ? import <nixpkgs> {}}: let
  buildToolsVersion = "30.0.3";
  cmakeVersion = "3.10.2";

  androidenv = pkgs.androidenv;
  androidComposition = androidenv.composeAndroidPackages {
    platformVersions = [
      "33"
      "34"
      "35"
      "latest"
    ];
    systemImageTypes = ["google_apis_playstore"];
    abiVersions = [
      "armeabi-v7a"
      "arm64-v8a"
    ];
    includeNDK = true;
    includeExtras = ["extras;google;auto"];
  };

  android-nixpkgs =
    pkgs.callPackage (import (builtins.fetchGit {
      url = "https://github.com/tadfisher/android-nixpkgs.git";
    })) {
      # Default; can also choose "beta", "preview", or "canary".
      channel = "stable";
    };

  android-sdk = android-nixpkgs.sdk (sdkPkgs:
    with sdkPkgs; [
      cmdline-tools-latest
      build-tools-33-0-0
      platform-tools
      platforms-android-33
      emulator
    ]);
in
  pkgs.mkShell rec {
    # nixpkgs.config.android_sdk.accept_license = true; # <-- this is needed

    # ANDROID_HOME = "${androidComposition.androidsdk}/libexec/android-sdk";
    # ANDROID_NDK_ROOT = "${ANDROID_HOME}/ndk-bundle";

    # # Use the same buildToolsVersion here
    # GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${ANDROID_HOME}/build-tools/${buildToolsVersion}/aapt2";

    buildInputs = with pkgs; [
      android-studio
      android-sdk
      kotlin-language-server
      kotlin
      jadx
      apktool
      # uber-apk-signer
      android-tools # Provides adb
      # jdk17 # Required for some tool internals
    ];

    shellHook = ''
      export PATH="$(echo "$ANDROID_HOME/cmake/${cmakeVersion}".*/bin):$PATH"

      echo "--- Android Reverse Engineering Lab ---"
      echo "Tools loaded: jadx, apktool, uber-apk-signer, adb"

      # Helper script to automate the build-sign-install loop
      repatch() {
        if [ -z "$1" ]; then
          echo "Usage: repatch <folder_name>"
          return 1
        fi

        echo "Building APK..."
        apktool b "$1" -o "$1_unsigned.apk"

        echo "Signing APK..."

        echo "Installing to device..."
        adb install "$1_unsigned-aligned-debugSigned.apk"

        echo "Done!"
      }
    '';
    # java -jar ${pkgs.uber-apk-signer}/share/java/uber-apk-signer.jar --apk "$1_unsigned.apk" --allowResign --overwrite
  }
