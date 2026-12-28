# Development tools.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    forgejo-cli
    gh
    go
    lazydocker
    lazygit
    lua
    lua.pkgs.luarocks # the plain luarocks package is built for Lua 5.2
    mani
    mise
    sops
    uv
  ];
}
