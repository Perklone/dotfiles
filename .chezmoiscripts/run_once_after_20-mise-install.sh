#!/bin/bash
eval "$(/opt/homebrew/bin/brew shellenv)"
mise install || echo "⚠️  mise install failed; re-run: mise install" >&2
