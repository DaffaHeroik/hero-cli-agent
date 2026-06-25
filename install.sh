#!/usr/bin/env bash
set -euo pipefail

HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
PROFILE_NAME="${1:-hero-cli-agent}"

echo "==> Installing Hero CLI Agent profile: $PROFILE_NAME"

if ! command -v hermes &>/dev/null; then
  echo "ERROR: Hermes belum terinstall. Install dulu:"
  echo "  curl -fsSL https://hermes-agent.nousresearch.com/install.sh | sh"
  exit 1
fi

mkdir -p "$HERMES_HOME/profiles/$PROFILE_NAME"

cp config.yaml "$HERMES_HOME/profiles/$PROFILE_NAME/config.yaml"

if [ -f .env ]; then
  cp .env "$HERMES_HOME/profiles/$PROFILE_NAME/.env"
  echo "=> .env copied"
else
  echo "=> .env tidak ditemukan. Copy dari .env.example:"
  echo "   cp .env.example $HERMES_HOME/profiles/$PROFILE_NAME/.env"
  echo "   lalu edit API key-nya"
fi

echo ""
echo "==> Selesai!"
echo ""
echo "Pakai:  hermes -p $PROFILE_NAME"
echo "Alias:  hermes profile create-alias $PROFILE_NAME"
