# Setup

Bootstrap a new macOS or Linux machine with [mise](https://mise.jdx.dev) and my dotfiles setup repository (no Homebrew or Stow required).

## New Machine

```bash
curl -fsSL https://raw.githubusercontent.com/ricardodantas/setup/main/setup.sh | bash
```

What this does:
1. Installs `mise`.
2. Uses your GitHub SSH key if available (e.g. via 1Password SSH agent), or authenticates via `gh` over HTTPS.
3. Runs `mise bootstrap --adopt` on `ricardodantas/dotfiles` (`main`), which:
   - Restores all tracked dotfiles directly into `~` and `~/.config/mise`
   - Installs system packages, apps, fonts, and Mac App Store apps natively via mise
   - Applies macOS preferences natively via `[bootstrap.settings.macos.defaults]`
   - Activates `zsh` and installs configured `[tools]`
   - Enables the `mise-history` background watcher for automatic two-way sync across machines

### Post-install (macOS)

1. Sign in to **1Password** and the **App Store** (for `mas` apps).
2. Open a new shell (relaunch Dock/Finder or log out and back in for all macOS defaults to take effect).

## Day-to-Day Commands

```bash
# Check tracked files, watcher health, and sync status
mise dot status

# Track a new config file
mise dot track ~/.config/example/config.toml

# Browse history, undo, or resolve sync conflicts
mise dot history
mise dot undo
mise dot conflicts

# Force an immediate sync / pull
mise dot sync && mise dot pull

# Manage system packages & apps
mise bootstrap packages status
mise bootstrap packages apply
mise bootstrap packages upgrade

# Check or re-apply macOS defaults
mise bootstrap macos defaults status
mise bootstrap macos defaults apply
```
