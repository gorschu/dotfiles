# Development tools.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    sops
  ];
}
