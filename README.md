# NodeBudget — Production Self-Hosted AI Agent, LiteLLM, MCP & n8n Docker Templates (2026)

Production-hardened Docker Compose stacks, Caddy 2.8 automatic HTTPS configs, hard virtual-key LLM budget guards, 2 GB Linux swap protection, and Ubuntu 24.04 bootstrap scripts for running AI agents, LiteLLM proxies, and workflow automation 24/7 without OOM crashes or runaway token bills.

- **Interactive LLM API vs On-Demand GPU Cloud vs Local AI Box Break-Even Calculator**: https://nodebudget.dev/tools/llm-api-vs-local-vs-gpu/
- **Claude Max ($100/$200) Worth-It & Weekly Limit Calculator**: https://nodebudget.dev/tools/claude-max-worth-it-calculator/
- **Local LLM VRAM & Mini PC Fit Checker (EQ14, M4 Pro, Strix Halo & GPUs)**: https://nodebudget.dev/tools/local-llm-vram-mini-pc-checker/
- **MCP Tool-Schema Token Overhead & LiteLLM VPS Payback Calculator**: https://nodebudget.dev/tools/mcp-token-overhead-calculator/
- **10 Hardware & Agent VPS Decision Spec Sheets**: https://nodebudget.dev/specs/
- **Interactive VPS Cost & 1-Click Docker Blueprint Generator**: https://nodebudget.dev/
- **Container RAM, Swap & OOM Sizing Calculator**: https://nodebudget.dev/tools/ram-sizing/
- **n8n / OpenClaw / Docker Error Decoder**: https://nodebudget.dev/tools/error-decoder/
- **2026 First-Party Linux 6.8 VPS Telemetry Lab & JSON Dataset**: https://nodebudget.dev/benchmarks/
- **Head-to-Head 2026 Comparisons**: [Local AI Box vs On-Demand GPU Cloud](https://nodebudget.dev/compare/local-ai-box-vs-gpu-cloud/) · [Best VPS for OpenClaw Hosting](https://nodebudget.dev/compare/best-vps-for-openclaw/) · [n8n vs Make vs Zapier](https://nodebudget.dev/compare/n8n-vs-make-vs-zapier/) · [RackNerd vs Hostinger vs DigitalOcean](https://nodebudget.dev/compare/racknerd-vs-hostinger-vs-digitalocean/) · [Strix Halo vs Mac mini M4 Pro vs VPS](https://nodebudget.dev/compare/beelink-n100-vs-mac-mini-m4-vs-vps/)

## Included Production Stacks

| Directory | Stack | Key Production Safeguards |
| --- | --- | --- |
| `litellm-mcp-budget-guard/` | LiteLLM Proxy + PostgreSQL 16 + Redis 7 + Caddy 2.8 | Per-agent daily `$2–$5` virtual-key hard spend caps, frontier-to-cheap failover, Redis `allkeys-lru` cache, zero public DB/proxy ports |
| `n8n-caddy-postgres/` | n8n Community + PostgreSQL 16 + Caddy 2.8 | Eliminates `SQLITE_BUSY`, automatic 7-day execution pruning (`EXECUTIONS_DATA_PRUNE=true`), automatic Let's Encrypt TLS |
| `openclaw-24x7-vps/` | OpenClaw 24/7 AI Agent + Caddy 2.8 | 2 GB Linux swap, `NODE_OPTIONS=--max-old-space-size=2048`, container memory cap preventing Exit Code 137 OOM kills |
| `ai-voice-receptionist-n8n-elevenlabs/` | n8n + PostgreSQL 16 + ElevenLabs Streaming Voice | Caddy `flush_interval -1` for sub-900ms streaming voice webhooks |
| `benchmark-repro.sh` | Reproducible Linux VPS Telemetry Check | Measures kernel, CPU, `fdatasync` disk I/O, and live process RSS |

## Quick Start (LiteLLM + MCP Budget Guard on Ubuntu 24.04)

```bash
git clone https://github.com/a895047059/stackpilot-ai-docker-templates.git
cd stackpilot-ai-docker-templates/litellm-mcp-budget-guard
cp .env.example .env
# Edit .env with strong random secrets & your domain
docker compose up -d
```

## Late-2026 Engineering Flagship Studies (NodeBudget)

All templates in this repository are backed by reproducible Linux 6.8 telemetry ([benchmark CLI repo](https://github.com/a895047059/nodebudget-vps-bench)):

- [Full Searchable Engineering Library (14 Curated Flagship Studies)](https://nodebudget.dev/guides/)
- [DGX Spark $6,950 vs AMD Strix Halo 128GB vs Mac Studio M4 Max (2026 Buyer Audit)](https://nodebudget.dev/guides/dgx-spark-6950-vs-strix-halo-vs-mac-studio-2026/)
- [Claude Code & Roo Code on Local Hardware vs GPU Cloud: 2026 Break-Even Math](https://nodebudget.dev/guides/claude-code-local-llm-vs-gpu-cloud-break-even/)
- [Cut Agent Token Bills 80%: Self-Hosted LiteLLM Proxy + Progressive MCP Gateway on a VPS](https://nodebudget.dev/guides/litellm-mcp-gateway-vps-cut-agent-token-bills/)
- [OpenClaw 2.0 vs Hermes Agent vs NanoClaw vs ZeroClaw (RAM, Isolation & Heartbeat Token Burn)](https://nodebudget.dev/guides/openclaw-vs-hermes-vs-nanoclaw-vs-zeroclaw/)
- [Strix Halo 128GB (GMKtec EVO-X2) vs Mac mini M4 Pro 48GB (2026 70B VRAM Math)](https://nodebudget.dev/guides/strix-halo-128gb-vs-mac-mini-m4-pro-vs-claude-api/)
- [Beelink EQ14 (Intel N150) vs Raspberry Pi 5 DRAM-Crisis BOM Audit](https://nodebudget.dev/guides/beelink-eq14-n150-vs-raspberry-pi-5-homelab-bom/)
- [Oracle Cloud Free Tier Reclamation & Zero-Loss n8n Escape Guide](https://nodebudget.dev/guides/oracle-cloud-free-tier-reclamation-n8n-migration-guide/)
- [Why 90% of 'Best VPS for n8n' Benchmarks Lie: Live 4K fsync & SQLite WAL Burst Study](https://nodebudget.dev/guides/why-cheap-vps-benchmarks-lie/)
- [The AI Agent Billing Trap: Zapier & Make vs Self-Hosting](https://nodebudget.dev/guides/ai-agent-billing-trap-zapier-make-n8n/)

## License

MIT License — maintained by [Yuanqiang Leng](https://nodebudget.dev/about/).
