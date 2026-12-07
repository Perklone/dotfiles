# dotfiles

These are my macOS dotfiles. [chezmoi](https://chezmoi.io) manages them.

## Set up a new Mac

1. Install [Homebrew](https://brew.sh).
2. Type these commands:
   ```sh
   /opt/homebrew/bin/brew install chezmoi
   chezmoi init --apply perklone
   ```
3. Sign in to the App Store.
4. If Bear or Gifski did not install, type `brew bundle --file ~/.local/share/chezmoi/Brewfile`.
5. In 1Password, open **Settings → Developer**.
6. Turn on **SSH agent** and **Sign Git commits**.
7. On GitHub, add the 1Password key as an **Authentication** key and as a **Signing** key.
8. Type `gh auth login`. Select **SSH**.
9. Set up Rectangle, Maccy, AltTab, BetterDisplay and Hidden Bar manually.

## What `chezmoi init --apply` does

```mermaid
flowchart TD
    A[chezmoi init --apply] --> B[10 brew bundle<br/>trust taps, install Brewfile]
    B --> C[Write dotfiles to ~]
    C --> D[Get oh-my-zsh archive]
    D --> E[20 mise install<br/>Node + Ruby]
    E --> F[30 agent skills<br/>~/.agents/skills → ~/.claude/skills]
    F --> G[40 macOS defaults<br/>Dock, screenshot folder]
```

- Step 10 runs again when the Brewfile changes.
- Steps 20, 30 and 40 run one time only.
- If a step fails, it shows a warning and the command to run it again. The next steps continue.

## Files

```text
.
├── Brewfile                    # apps and CLI tools
├── .chezmoiexternal.toml       # oh-my-zsh archive
├── .chezmoiscripts/            # steps 10–40
├── dot_zshrc, dot_zprofile     # shell
├── dot_gitconfig               # Git, signed with 1Password
├── private_dot_ssh/            # SSH, uses the 1Password agent
├── dot_oh-my-zsh/custom/themes # "common" prompt theme
└── dot_config/                 # nvim, ghostty, mise, gh, lazygit, git, flameshot
```

## Notes

- oh-my-zsh is an archive, not a Git clone. Thus `omz update` does not work. `chezmoi apply` updates it each week.
- This repository is public. Do not put secrets in it.
