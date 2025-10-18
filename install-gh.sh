#!/usr/bin/env bash
# Install GitHub CLI (gh) on Debian/Ubuntu-based systems, such as Raspberry Pi OS.
set -euo pipefail

log() {
  printf '[install-gh] %s\n' "$*"
}

require_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    log "Missing required command: $cmd"
    log "Aborting."
    exit 1
  fi
}

if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
  SUDO=""
else
  require_cmd sudo
  SUDO="sudo"
fi

require_cmd apt-get
require_cmd dpkg

ARCH=$(dpkg --print-architecture)
KEYRING=/usr/share/keyrings/githubcli-archive-keyring.gpg
LIST_FILE=/etc/apt/sources.list.d/github-cli.list
REPO_LINE="deb [arch=${ARCH} signed-by=${KEYRING}] https://cli.github.com/packages stable main"

log "Ensuring curl is available"
if ! command -v curl >/dev/null 2>&1; then
  log "Installing curl"
  $SUDO apt-get update
  $SUDO apt-get install -y curl
fi

log "Installing GitHub CLI signing key"
if [[ ! -f "$KEYRING" ]]; then
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | \
    $SUDO dd of="$KEYRING" status=none
  $SUDO chmod go+r "$KEYRING"
else
  log "Keyring already present at $KEYRING"
fi

log "Configuring GitHub CLI apt repository"
if [[ ! -f "$LIST_FILE" ]] || ! grep -Fxq "$REPO_LINE" "$LIST_FILE"; then
  echo "$REPO_LINE" | $SUDO tee "$LIST_FILE" >/dev/null
else
  log "Repository already configured"
fi

log "Updating package index"
$SUDO apt-get update

log "Installing gh"
$SUDO apt-get install -y gh

log "GitHub CLI installation complete"
