#!/usr/bin/env bash
set -euo pipefail

REPO_SLUG="ricardodantas/dotfiles"
SSH_URL="git@github.com:${REPO_SLUG}.git"
HTTPS_URL="https://github.com/${REPO_SLUG}.git"

echo "==> Installing mise (if needed)..."
if ! command -v mise >/dev/null 2>&1; then
  curl -fsSL https://mise.run | sh
fi
export PATH="$HOME/.local/bin:$HOME/.local/share/mise/shims:$PATH"

echo "==> Checking GitHub authentication..."
if ssh -o BatchMode=yes -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
  REPO_URL="$SSH_URL"
  echo "Using SSH: $REPO_URL"
else
  echo "SSH auth to GitHub not available; authenticating via GitHub CLI (HTTPS)..."
  mise exec gh@latest -- gh auth status --hostname github.com >/dev/null 2>&1 || \
    mise exec gh@latest -- gh auth login --hostname github.com --git-protocol https --web
  mise exec gh@latest -- gh auth setup-git --hostname github.com
  REPO_URL="$HTTPS_URL"
  echo "Using HTTPS: $REPO_URL"
fi

echo "==> Adopting dotfiles and bootstrapping machine..."
mise bootstrap --adopt "$REPO_URL" "$@"

echo ""
echo "==> Bootstrap complete!"
if [[ "$(uname -s)" == "Darwin" ]]; then
  echo "Next on macOS:"
  echo "  1. Open 1Password and sign in (and sign in to the App Store for mas apps)."
  echo "  2. Open a new shell (relaunch Dock/Finder or log out and back in for all macOS defaults to take effect)."
else
  echo "Open a new shell to activate mise and your shell config."
fi
