# Desktop applications.
{ pkgs, llmAgents, ... }:

{
  home.packages = [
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
    # The default wrapper replaces /usr, which hides Fedora's git, QEMU and other
    # tools from Claude. Only NixOS needs it.
    (llmAgents.claude-desktop.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    }).unwrapped
    # The default wrapper also patches the tools ChatGPT downloads to ~/.cache,
    # which only NixOS needs. The plain package takes no flags.
    (pkgs.symlinkJoin {
      name = "chatgpt";
      paths = [ llmAgents.chatgpt.unwrapped ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = "wrapProgram $out/bin/chatgpt --add-flags --password-store=gnome-libsecret";
    })
    (pkgs.vscode.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
  ];
}
