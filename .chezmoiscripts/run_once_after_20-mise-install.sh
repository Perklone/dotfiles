#!/bin/bash
# Install the global Node/Ruby versions from ~/.config/mise/config.toml
set -euo pipefail
eval "$(/opt/homebrew/bin/brew shellenv)"
mise install
