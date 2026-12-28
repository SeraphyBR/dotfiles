# Shared user helper scripts installed across Linux and macOS hosts.
{ lib, pkgs, ... }:

let
  nix-gh-token = pkgs.writeShellApplication {
    name = "nix-gh-token";
    runtimeInputs =
      [
        pkgs.coreutils
        pkgs.curl
        pkgs.jq
      ]
      ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.xdg-utils ];
    text = builtins.readFile ./nix-gh-token.sh;
  };
in
{
  home.packages = [
    nix-gh-token
  ];
}
