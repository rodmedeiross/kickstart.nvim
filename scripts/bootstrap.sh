#!/usr/bin/env sh
# Installs what the editor itself needs on macOS and Linux: Neovim, git, a C compiler,
# ripgrep, fd and the archive tools Mason uses. Language toolchains (go, node, dotnet,
# java, ...) are yours to install; languages without their toolchain stay off.
# Safe to run again.
#
# NVIM_FROM_RELEASE=1 installs the official Neovim build into ~/.local instead of using
# the package manager. Linux always does that when the packaged Neovim is too old.
set -eu

MIN_NVIM_MINOR=12

say() { printf '==> %s\n' "$*"; }
has() { command -v "$1" >/dev/null 2>&1; }

as_root() {
  if [ "$(id -u)" -eq 0 ]; then "$@"; else sudo "$@"; fi
}

nvim_is_recent() {
  has nvim || return 1
  version=$(nvim --version | head -n 1)
  major=$(printf '%s' "$version" | sed -E 's/^NVIM v([0-9]+)\..*/\1/')
  minor=$(printf '%s' "$version" | sed -E 's/^NVIM v[0-9]+\.([0-9]+).*/\1/')
  [ "$major" -gt 0 ] || [ "$minor" -ge "$MIN_NVIM_MINOR" ]
}

# $1 is the system name used in the release files: macos or linux
install_nvim_release() {
  case "$(uname -m)" in
    x86_64 | amd64) arch=x86_64 ;;
    aarch64 | arm64) arch=arm64 ;;
    *) say "Unsupported architecture $(uname -m): install Neovim 0.$MIN_NVIM_MINOR+ yourself"; return 1 ;;
  esac
  name="nvim-$1-$arch"
  url="https://github.com/neovim/neovim/releases/latest/download/$name.tar.gz"
  say "Installing Neovim from $url"
  mkdir -p "$HOME/.local/opt" "$HOME/.local/bin"
  rm -rf "$HOME/.local/opt/nvim" "$HOME/.local/opt/$name"
  curl -fsSL "$url" | tar -xz -C "$HOME/.local/opt"
  mv "$HOME/.local/opt/$name" "$HOME/.local/opt/nvim"
  ln -sf "$HOME/.local/opt/nvim/bin/nvim" "$HOME/.local/bin/nvim"
  case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) say "Add $HOME/.local/bin to your PATH" ;;
  esac
}

install_macos() {
  if ! xcode-select -p >/dev/null 2>&1; then
    say "Installing the Xcode Command Line Tools (git and the C compiler); run this script again when it finishes"
    xcode-select --install
    exit 0
  fi
  if ! has brew; then
    say "Homebrew is required: https://brew.sh"
    exit 1
  fi
  has rg || brew install ripgrep
  has fd || brew install fd
  if ! nvim_is_recent; then
    if [ "${NVIM_FROM_RELEASE:-0}" = 1 ]; then
      install_nvim_release macos
    else
      brew install neovim
    fi
  fi
}

install_linux() {
  if has apt-get; then
    as_root apt-get update
    as_root apt-get install -y git curl unzip tar gzip ripgrep fd-find build-essential
  elif has dnf; then
    as_root dnf install -y git curl unzip tar gzip ripgrep fd-find gcc
  elif has pacman; then
    as_root pacman -S --needed --noconfirm git curl unzip tar gzip ripgrep fd gcc
  elif has zypper; then
    as_root zypper install -y git curl unzip tar gzip ripgrep fd gcc
  else
    say "No supported package manager found: install git, curl, unzip, tar, gzip, ripgrep, fd and a C compiler yourself"
  fi
  nvim_is_recent || install_nvim_release linux
}

case "$(uname -s)" in
  Darwin) install_macos ;;
  Linux) install_linux ;;
  *) say "Use scripts/bootstrap.ps1 on Windows"; exit 1 ;;
esac

say "Done. Start nvim once to install plugins and tools, then run :checkhealth langs"
