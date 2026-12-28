# AI tools.
{ pkgs, llmAgents, ... }:

{
  home.packages = [
    llmAgents.antigravity-cli
    llmAgents.claude-code
    llmAgents.codex
    llmAgents.copilot-cli
    llmAgents.herdr
    # See apps.nix for the password-store flags.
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
  ];
}
