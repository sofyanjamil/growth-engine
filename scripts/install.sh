#!/usr/bin/env bash
# growth-engine installer (macOS / Linux / WSL)
# Usage: curl -fsSL https://raw.githubusercontent.com/sofyanjamil/growth-engine/main/scripts/install.sh | bash
set -euo pipefail

REPO_URL="https://github.com/sofyanjamil/growth-engine"
PLUGIN_DIR="${HOME}/.claude/plugins/growth-engine"
PARENT_DIR="$(dirname "${PLUGIN_DIR}")"

# Colors (only if terminal supports them)
if [ -t 1 ]; then
  GREEN='\033[0;32m'
  YELLOW='\033[1;33m'
  BLUE='\033[0;34m'
  NC='\033[0m'
else
  GREEN=''; YELLOW=''; BLUE=''; NC=''
fi

printf "${BLUE}growth-engine installer${NC}\n"
printf "  target: %s\n\n" "${PLUGIN_DIR}"

# Check git is installed
if ! command -v git >/dev/null 2>&1; then
  printf "${YELLOW}git not found.${NC} Install git first: https://git-scm.com/downloads\n" >&2
  exit 1
fi

# Ensure parent dir exists
mkdir -p "${PARENT_DIR}"

if [ -d "${PLUGIN_DIR}/.git" ]; then
  printf "${YELLOW}existing install found — updating via git pull...${NC}\n"
  git -C "${PLUGIN_DIR}" pull --ff-only
elif [ -d "${PLUGIN_DIR}" ]; then
  printf "${YELLOW}existing non-git install found at ${PLUGIN_DIR}.${NC}\n"
  printf "  Backing up to ${PLUGIN_DIR}.bak.$(date +%s) and cloning fresh.\n"
  mv "${PLUGIN_DIR}" "${PLUGIN_DIR}.bak.$(date +%s)"
  git clone --depth 1 "${REPO_URL}" "${PLUGIN_DIR}"
else
  printf "cloning %s...\n" "${REPO_URL}"
  git clone --depth 1 "${REPO_URL}" "${PLUGIN_DIR}"
fi

printf "\n${GREEN}installed${NC} at ${PLUGIN_DIR}\n"
printf "\nnext steps:\n"
printf "  1. restart Claude Code (or start a new session)\n"
printf "  2. run ${BLUE}/growth${NC} inside any project to start the full pipeline\n"
printf "     or ${BLUE}/growth-market${NC} / ${BLUE}/growth-content${NC} / ${BLUE}/growth-seo${NC} for individual phases\n"
printf "\ndocs: ${REPO_URL}#readme\n"
