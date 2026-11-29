# LiteLLM Proxy + Progressive MCP Budget Guard (4 GB–8 GB VPS)

Production Docker Compose stack engineered to stop **$300/month runaway AI agent token bills** with hard per-agent daily caps, Redis semantic/exact caching, automatic frontier-to-cheap model failover, and Caddy 2.8 HTTPS isolation (zero exposed ports `4000/5432/6379`).

## Architecture & Memory Budget

- **Idle footprint**: ~687 MB combined RSS (PostgreSQL 16 + Redis 7 + LiteLLM 2 workers + Caddy 2.8)
- **Burst peak**: ~3.06 GB under concurrent multi-agent loops (provision **4 GB RAM + 2 GB Linux swap** minimum, or **8 GB NVMe** for multi-agent teams)
- **Full engineering study & MCP token-bloat math**: [Cut Agent Token Bills 80%: LiteLLM + Progressive MCP Gateway on a VPS](https://nodebudget.dev/guides/litellm-mcp-gateway-vps-cut-agent-token-bills/)
- **Interactive 24-month break-even tool**: [LLM API vs On-Demand GPU Cloud vs Local AI Box Calculator](https://nodebudget.dev/tools/llm-api-vs-local-vs-gpu/)

## Quick Start

```bash
cp .env.example .env
# Edit .env with strong random secrets & your domain
docker compose up -d
chmod +x issue-agent-key.sh
LLM_DOMAIN=llm.example.com LITELLM_MASTER_KEY=sk-... ./issue-agent-key.sh coding-agent 5.0
```
