# Global development toolchains shared across hosts.
{ pkgs, ... }:

{
  programs.java.enable = true;

  environment.systemPackages = with pkgs; [
    # C / C++ / Lua / build tools
    binutils.bintools
    bzip2
    clang
    clang-tools
    cmake
    gcc
    gdb
    gnumake
    lua
    musl
    pkg-config
    zlib

    # Rust
    lldb
    rust-analyzer
    rustup

    # Nix
    nil
    nixd
    nixfmt

    # Node.js
    nodejs
    yarn
  ];
}
