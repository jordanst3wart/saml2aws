# Usage:
#   nix-shell             # enter the shell
#   nix-shell --run "make test"
{ pkgs ? import <nixpkgs> { } }:

let
  browserLibs = pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux (with pkgs; [
    alsa-lib
    at-spi2-atk
    atk
    cairo
    cups
    dbus
    expat
    glib
    libdrm
    libgbm
    libx11
    libxcb
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxkbcommon
    libxrandr
    mesa
    nspr
    nss
    pango
    systemd
  ]);
in
pkgs.mkShell {
  packages = with pkgs; [
    # On macOS /usr/bin/git is an xcrun shim that breaks under the Nix (needed for looking up the commit)
    git
    go
    gnumake
    goreleaser
  ] ++ browserLibs;

  shellHook = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isLinux ''
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath browserLibs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';
}
