#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="senthilrameshjv"
REPO_NAME="claude-context-audit"
REF="${1:-main}"
ARCHIVE_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/${REF}.tar.gz"
TMP_DIR="$(mktemp -d)"
ARCHIVE_PATH="${TMP_DIR}/archive.tar.gz"
EXTRACT_DIR="${TMP_DIR}/extract"
PREFIX="${REPO_NAME}-${REF}"

cleanup() {
  rm -rf "${TMP_DIR}"
}

trap cleanup EXIT

mkdir -p "${EXTRACT_DIR}"

curl -fsSL "${ARCHIVE_URL}" -o "${ARCHIVE_PATH}"
tar -xzf "${ARCHIVE_PATH}" -C "${EXTRACT_DIR}"

SOURCE_ROOT="${EXTRACT_DIR}/${PREFIX}"

if [ ! -d "${SOURCE_ROOT}" ]; then
  echo "Could not find extracted archive at ${SOURCE_ROOT}" >&2
  exit 1
fi

cp -R "${SOURCE_ROOT}/.claude" .
cp -R "${SOURCE_ROOT}/.agents" .
cp -R "${SOURCE_ROOT}/.opencode" .
cp "${SOURCE_ROOT}/CLAUDE.md" .
cp "${SOURCE_ROOT}/AGENTS.md" .

echo "Installed Claude, OpenCode, and Codex context artifacts into $(pwd)"
echo "Next: update CLAUDE.md and AGENTS.md for this project, then reload your assistant."
