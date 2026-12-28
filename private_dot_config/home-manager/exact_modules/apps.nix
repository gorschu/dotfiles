# Desktop applications.
{ pkgs, ... }:

{
  home.packages = [
    pkgs.goland
    # Chromium and Electron do not detect the keyring on Niri, hence the
    # password-store flags.
    (pkgs.google-chrome.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
    (pkgs.vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = true;
      commandLineArgs = "--password-store=gnome-libsecret";
    })
    (pkgs.vscode.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
  ];
}
