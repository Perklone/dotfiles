# dotfiles

Managed with [chezmoi](https://chezmoi.io).

## New machine

1. Install Homebrew: https://brew.sh
2. Install and apply everything:
   ```sh
   /opt/homebrew/bin/brew install chezmoi
   chezmoi init --apply perklone
   ```
   This writes the dotfiles, pulls oh-my-zsh, then runs:
   - `brew bundle` on the [Brewfile](Brewfile) (re-runs whenever the Brewfile changes)
   - `mise install` (global Node/Ruby from `~/.config/mise/config.toml`)
   - agent skills reinstall (`~/.agents/skills`, symlinked into `~/.claude/skills`)
   - macOS defaults (Dock size/recents, screenshot folder)
3. Manual steps:
   - Sign in to the App Store, then re-run `brew bundle --file ~/.local/share/chezmoi/Brewfile` if Bear/Gifski failed
   - 1Password → Settings → Developer → enable **SSH agent** and **Sign Git commits**
   - GitHub → Settings → SSH keys: make sure the 1Password key is added as both an **Authentication** and a **Signing** key
   - `gh auth login` (choose SSH)
   - Re-configure Rectangle, Maccy, AltTab, BetterDisplay, Hidden Bar; log in to AWS SSO / Slack / etc.

## Not in here on purpose

Secrets (API keys, tokens) — this repo is public. Claude Code `settings.json` is set up by the work gateway installer.
