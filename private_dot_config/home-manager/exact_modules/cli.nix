# Shell and terminal tools.
{ pkgs, ... }:

{
  home.packages =
    (with pkgs; [
      atuin
      bat
      btop
      clipboard-jh
      dix
      eza
      fastfetch
      fd
      fzf
      gdu
      glow
      gum
      neovim
      pandoc
      qpdf
      renameutils
      ripgrep
      spotify-player
      starship
      todoman
      topgrade
      trash-cli
      vivid
      yazi
      zoxide
    ])
    ++ (with pkgs.bat-extras; [
      batdiff
      batgrep
      batman
      batpipe
      batwatch
    ]);
}
