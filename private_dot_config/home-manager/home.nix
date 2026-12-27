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
      # The default wrapper replaces /usr, which hides Fedora's git, QEMU and other
      # tools from Claude. Only NixOS needs it.
      (llmAgents.claude-desktop.override {
        # Electron does not detect the keyring on Niri, same as in VS Code's argv.json.
        commandLineArgs = "--password-store=gnome-libsecret";
      }).unwrapped
    ];
  };

  # Sets XDG_DATA_DIRS for launchers and builds the GPU driver bundle. Switching
  # prints the sudo command that links the bundle to /run/opengl-driver.
  targets.genericLinux.enable = true;

  # The home-manager command itself.
  programs.home-manager.enable = true;
}
