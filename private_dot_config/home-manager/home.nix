# Packages only. chezmoi owns every dotfile and user service, so leave the
# programs.*, services.* and xdg.configFile options of Home Manager alone.
{ pkgs, llmAgents, ... }:

{
  home = {
    username = "gorschu";
    homeDirectory = "/home/gorschu";
    stateVersion = "26.05";

    packages = [
      (pkgs.vivaldi.override {
        proprietaryCodecs = true;
        enableWidevine = true;
      })
      # Cowork only looks for QEMU in /usr/bin, and the app runs with its own /usr.
      (llmAgents.claude-desktop.override (old: {
        buildFHSEnv =
          args:
          old.buildFHSEnv (args // { targetPkgs = p: args.targetPkgs p ++ [ pkgs.qemu_kvm ]; });
      }))
    ];
  };

  # Sets XDG_DATA_DIRS for launchers and builds the GPU driver bundle. Switching
  # prints the sudo command that links the bundle to /run/opengl-driver.
  targets.genericLinux.enable = true;

  # The home-manager command itself.
  programs.home-manager.enable = true;
}
