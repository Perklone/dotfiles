# dotfiles

Managed with [chezmoi](https://chezmoi.io).

## New machine

1. Install [Homebrew](https://brew.sh), then:
   ```sh
   /opt/homebrew/bin/brew install chezmoi
   chezmoi init --apply perklone
   ```
   This applies the dotfiles, pulls oh-my-zsh, and runs `.chezmoiscripts/` (brew bundle, mise, agent skills, macOS defaults).
2. Sign in to the App Store; if Bear/Gifski failed, re-run `brew bundle --file ~/.local/share/chezmoi/Brewfile`.
3. 1Password → Settings → Developer: enable **SSH agent** and **Sign Git commits**.
4. GitHub → SSH keys: add the 1Password key as both an **Authentication** and a **Signing** key.
5. `gh auth login` (SSH).
6. Configure Rectangle, Maccy, AltTab, BetterDisplay, Hidden Bar.

oh-my-zsh is an archive, not a git clone: `omz update` won't work; `chezmoi apply` refreshes it weekly.

No secrets in this repo — it's public.
