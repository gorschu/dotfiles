# Packages only. chezmoi owns every dotfile and user service, so leave the
# programs.*, services.* and xdg.configFile options of Home Manager alone.
{ lib, pkgs, ... }:

{
  imports = [
    ./modules/ai.nix
    ./modules/apps.nix
    ./modules/cli.nix
    ./modules/cloud.nix
    ./modules/dev.nix
    ./modules/fonts.nix
  ];

  home = {
    username = "gorschu";
    homeDirectory = "/home/gorschu";
    stateVersion = "26.05";

    # List the package changes on every switch.
    activation.showChanges = lib.hm.dag.entryAfter [ "installPackages" ] ''
      if [[ -v oldGenPath && "$oldGenPath" != "$newGenPath" ]]; then
        ${pkgs.dix}/bin/dix diff "$oldGenPath" "$newGenPath" || true
      fi
    '';
  };

  # Sets XDG_DATA_DIRS for launchers and builds the GPU driver bundle. Switching
  # prints the sudo command that links the bundle to /run/opengl-driver.
  targets.genericLinux.enable = true;

  # The home-manager command itself.
  programs.home-manager.enable = true;
}
