#!/usr/bin/env bash
set -euo pipefail
# Issue a hard-capped 24h virtual key for an autonomous AI agent (stops runaway token loops)
: "${LLM_DOMAIN:?Set LLM_DOMAIN in environment}"
: "${LITELLM_MASTER_KEY:?Set LITELLM_MASTER_KEY in environment}"
ALIAS="${1:-nightly-agent}"
BUDGET_USD="${2:-2.0}"

curl -fsS -X POST "https://${LLM_DOMAIN}/key/generate" \
  -H "Authorization: Bearer ${LITELLM_MASTER_KEY}" \
  -H "Content-Type: application/json" \
  -d "{\"models\":[\"agent-fast\",\"agent-plan\"],\"max_budget\":${BUDGET_USD},\"budget_duration\":\"24h\",\"key_alias\":\"${ALIAS}\"}"
echo ""
