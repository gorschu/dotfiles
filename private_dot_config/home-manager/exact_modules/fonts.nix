# Only fonts that Fedora does not package. The rest are in the desktop role of
# the Ansible repository, because Flatpaks see Fedora's fonts but not these.
{ pkgs, ... }:

{
  # Tells fontconfig about the Nix profile. An exception to the packages only
  # rule: chezmoi keeps its own files next to the two generated ones.
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    iosevka-bin
    maple-mono.variable
    monaspace
    nerd-fonts.symbols-only
  ];
}
