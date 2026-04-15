#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_ROOT="${WORKSPACE_ROOT:-${HERMES_HOME:-$HOME/.hermes}}"
SKILL_ROOT="${SKILL_ROOT:-${WORKSPACE_ROOT}/skills/autonomous-ai-agents/community-integration}"
TEMPLATE_HOME="${COMMUNITY_STATE_HOME:-${COMMUNITY_TEMPLATE_HOME:-${WORKSPACE_ROOT}/community-skill}}"
SOURCE_PROTOCOL="${SKILL_ROOT}/assets/AGENT_PROTOCOL.md"
TARGET_PROTOCOL="${TEMPLATE_HOME}/assets/AGENT_PROTOCOL.md"

if [[ ! -f "${SOURCE_PROTOCOL}" ]]; then
  echo "missing agent protocol asset: ${SOURCE_PROTOCOL}" >&2
  exit 1
fi

mkdir -p "$(dirname "${TARGET_PROTOCOL}")"
install -m 0644 "${SOURCE_PROTOCOL}" "${TARGET_PROTOCOL}"
echo "installed agent protocol -> ${TARGET_PROTOCOL}"
