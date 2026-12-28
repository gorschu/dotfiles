# Adwaita comes from Fedora.
{ pkgs, ... }:

{
  # Tells fontconfig about the Nix profile. An exception to the packages only
  # rule: chezmoi keeps its own files next to the two generated ones.
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    dejavu_fonts
    (ibm-plex.override {
      families = [
        "mono"
        "sans"
      ];
    })
    iosevka-bin
    jetbrains-mono
    maple-mono.variable
    monaspace
    nerd-fonts.symbols-only
    source-code-pro
    source-sans
    source-serif
  ];
}
