# Terminal application retained across desktop profiles.
{ pkgs, ... }:

{
  home.packages = [ pkgs.kitty ];
}
