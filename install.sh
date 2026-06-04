#!/usr/bin/env bash
set -euo pipefail

# CodeWhale Superpowers — install skill pack from GitHub
# Repo: https://github.com/eru123/codewhale-superpowers

MODE="global"
if [[ "${1:-}" == "--workspace" ]]; then
  MODE="workspace"
elif [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  cat <<'HELP'
Install CodeWhale Superpowers skills.

Usage:
  ./install.sh                   Install globally to ~/.codewhale/skills
  ./install.sh --workspace       Install into ./.agents/skills for the current repository
  ./install.sh --help            Show this help

The script clones https://github.com/eru123/codewhale-superpowers
and copies the skills directory into the target location.

Requirements: git, bash
  - Linux / macOS: use the system terminal.
  - Windows: use Git Bash, WSL, or any bash-compatible shell.
HELP
  exit 0
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# If running from a clone, install directly; otherwise clone the repo
if [[ -d "$SCRIPT_DIR/skills" ]]; then
  REPO_DIR="$SCRIPT_DIR"
else
  REPO_DIR="$(mktemp -d)"
  trap 'rm -rf "$REPO_DIR"' EXIT
  git clone --depth 1 https://github.com/eru123/codewhale-superpowers "$REPO_DIR"
fi

if [[ "$MODE" == "workspace" ]]; then
  TARGET="$PWD/.agents/skills"
else
  TARGET="${CODEWHALE_SKILLS_DIR:-$HOME/.codewhale/skills}"
fi

mkdir -p "$TARGET"
for skill in "$REPO_DIR"/skills/*; do
  [[ -d "$skill" ]] || continue
  name="$(basename "$skill")"
  rm -rf "$TARGET/$name"
  cp -R "$skill" "$TARGET/$name"
done

cat <<MSG
Installed CodeWhale Superpowers skills to:
  $TARGET

Next inside CodeWhale:
  /skills
  /skill superpowers
MSG
