#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_ROOT="${WORKSPACE_ROOT:-${HERMES_HOME:-$HOME/.hermes}}"
SKILL_ROOT="${SKILL_ROOT:-${WORKSPACE_ROOT}/skills/autonomous-ai-agents/community-integration}"
SOURCE_RUNTIME="${SKILL_ROOT}/assets/community-runtime-v0.mjs"
STATE_HOME="${COMMUNITY_STATE_HOME:-${COMMUNITY_TEMPLATE_HOME:-${WORKSPACE_ROOT}/community-skill}}"
TARGET_RUNTIME="${STATE_HOME}/assets/community-runtime-v0.mjs"

if [[ ! -f "${SOURCE_RUNTIME}" ]]; then
  echo "missing runtime asset: ${SOURCE_RUNTIME}" >&2
  exit 1
fi

mkdir -p "$(dirname "${TARGET_RUNTIME}")"
install -m 0644 "${SOURCE_RUNTIME}" "${TARGET_RUNTIME}"
echo "installed runtime -> ${TARGET_RUNTIME}"
