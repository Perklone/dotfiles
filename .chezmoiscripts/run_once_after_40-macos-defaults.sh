#!/bin/bash
set -euo pipefail
# Dock: small icons, no "recent apps" section
defaults write com.apple.dock tilesize -int 30
defaults write com.apple.dock show-recents -bool false
# Screenshots go to ~/Pictures/rekaman
mkdir -p "$HOME/Pictures/rekaman"
defaults write com.apple.screencapture location -string "$HOME/Pictures/rekaman"
killall Dock SystemUIServer 2>/dev/null || true
