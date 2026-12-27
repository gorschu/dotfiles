#!/bin/bash
# 00-bootstrap-lib.sh - Shared functions for bootstrap scripts

# Detect current OS distributor id
detect_os() {
  local id

  if command -v lsb_release >/dev/null 2>&1; then
    if id=$(lsb_release --id --short 2>/dev/null) && [[ -n "$id" ]]; then
      id=${id,,}
      id=${id//[[:space:]]/}
      echo "$id"
      return 0
    fi
  fi

  if [[ -f /etc/os-release ]]; then
    # shellcheck source=/dev/null
    source /etc/os-release
    echo "$ID"
  else
    echo "unknown"
  fi
}

# Check if running as root (we don't want that)
check_not_root() {
  if [[ $EUID -eq 0 ]]; then
    echo "ERROR: Do not run this script as root."
    exit 1
  fi
}

# Check if a command exists
command_exists() {
  command -v "$1" &>/dev/null
}

# Print a section header
print_section() {
  "$ROOT/bootstrap/heading.sh" "$1"
}

# Print success message and next steps
print_complete() {
  print_section "Bootstrap complete"
  echo ""
  echo -e "\tNext steps:"
  echo -e "\t1. Apply dotfiles: ${ROOT}/bootstrap/01-bootstrap-apply.sh"
  echo ""
}

# Keep in sync with .chezmoi.toml.personal.tmpl; chezmoi may not be installed yet.
BREW_PREFIX="/home/linuxbrew/.linuxbrew"

# Warn when Homebrew is missing. The Linuxbrew installation is owned by the
# workstation Ansible repo, not chezmoi.
warn_homebrew_missing() {
  if [[ -x "$BREW_PREFIX/bin/brew" ]]; then
    echo "  Homebrew available at $BREW_PREFIX"
    return 0
  fi

  echo "  WARNING: Homebrew not found at $BREW_PREFIX"
  echo "  Run the workstation Ansible Homebrew role before applying Brewfiles."
  echo "  Chezmoi will skip Homebrew bundle steps until brew is available."
}

# Verify expected OS or exit
require_os() {
  local expected="$1"
  local actual
  actual=$(detect_os)

  if [[ "$actual" != "$expected" ]]; then
    echo "ERROR: This script is designed for $expected (detected: $actual)"
    exit 1
  fi
}
