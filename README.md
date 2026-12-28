# My dotfiles, managed by [chezmoi](https://github.com/twpayne/chezmoi)

Companion repository for my workstations living at [ansible-workstations-fedora](https://github.com/gorschu/ansible-workstations-fedora).

## What we try to achieve

- be as distribution/OS-agnostic as practical. Chezmoi manages dotfiles and runs
  Home Manager, which installs command line tools and desktop apps from Nix;
  the companion Ansible repository manages Fedora system packages, and
  [mise](https://mise.jdx.dev/) provides repository tooling and global userland tools.
  During `chezmoi apply`, Home Manager installs mise and uv first, then
  a separate script installs missing tools declared in `~/.config/mise/config.toml`.
- be as declarative as possible. Nix only provides the packages and chezmoi keeps
  the configs, so we don't have to be as straight as full nix and can keep our day job.
