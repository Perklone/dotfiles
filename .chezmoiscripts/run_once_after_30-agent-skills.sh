#!/bin/bash
# Installs into ~/.agents/skills, symlinked into ~/.claude/skills
eval "$(/opt/homebrew/bin/brew shellenv)"
failed=()

add() {
  local src=$1; shift
  mise exec node -- npx -y skills@latest add "$src" -g -a claude-code -y --skill "$@" || failed+=("$src")
}

add mattpocock/skills ask-matt batch-grill-me caveman code-review codebase-design design-an-interface \
  diagnose diagnosing-bugs domain-modeling edit-article git-guardrails-claude-code grill-me grill-with-docs \
  grilling handoff implement improve-codebase-architecture migrate-to-shoehorn obsidian-vault qa \
  request-refactor-plan research resolving-merge-conflicts review scaffold-exercises setup-matt-pocock-skills \
  setup-pre-commit tdd teach to-issues to-prd to-spec to-tickets triage ubiquitous-language wait-what \
  wayfinder write-a-skill writing-beats writing-fragments writing-great-skills writing-shape zoom-out
add emilkowalski/skill animation-vocabulary apple-design emil-design-eng find-animation-opportunities \
  improve-animations pick-ui-library prototype review-animations
add vercel-labs/skills find-skills
add github/gh-stack gh-stack
add humanlayer/skills show-me

(( ${#failed[@]} )) && echo "⚠️  skills failed for: ${failed[*]} (re-run: bash ~/.local/share/chezmoi/.chezmoiscripts/run_once_after_30-agent-skills.sh)" >&2
exit 0
