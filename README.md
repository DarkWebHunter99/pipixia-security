# Pipixia Security - AI Agent Cybersecurity Expert Platform

An AI-driven multi-agent cybersecurity expert platform built on [OpenClaw](https://github.com/anthropics/openclaw). Deploys 4 specialized AI agents that connect to Feishu (Lark) for real-time security consultation, autonomous learning, and continuous self-evolution.

## Architecture

```
┌─────────────────────────────────────────────────┐
│                   Feishu / Lark                  │
│         (WebSocket Real-time Messaging)          │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│              OpenClaw Gateway (Port 18789)        │
│         Token Auth + Device Pairing              │
└──────────────────────┬──────────────────────────┘
                       │
      ┌────────────────┼────────────────┐
      │                │                │
┌─────▼─────┐  ┌──────▼──────┐  ┌─────▼─────┐
│  皮皮虾    │  │  编程虾      │  │  安全虾    │  ┌──────────┐
│  (main)    │  │  (coder)    │  │ (security) │  │  聊天虾   │
│  Security  │  │  Code Dev   │  │  SecOps    │  │  (social) │
│  Expert    │  │  & Debug    │  │  Monitor   │  │  Chat     │
└────────────┘  └─────────────┘  └────────────┘  └──────────┘
      │                │                │                │
      └────────────────┴────────────────┴────────────────┘
                              │
              ┌───────────────┼───────────────┐
              │               │               │
     ┌────────▼──┐  ┌────────▼──┐  ┌────────▼──┐
     │ GLM-5.1   │  │ Feishu    │  │ Edge TTS  │
     │ GLM-5     │  │ OpenAPI   │  │ MiniMax   │
     │ GLM-4.7   │  │ 20+ Tools │  │ FFmpeg    │
     │ ...13     │  │           │  │           │
     └───────────┘  └───────────┘  └───────────┘
```

## Core Features

### Multi-Agent System
4 AI agents with independent personas, each bound to a dedicated Feishu bot account with automatic routing:
- **皮皮虾 (main)** — Cybersecurity expert, primary agent for security consultation and learning
- **编程虾 (coder)** — Programming specialist for code development and debugging
- **安全虾 (security)** — Security operations for monitoring and incident response
- **聊天虾 (social)** — Social assistant for group chat interaction

### Feishu / Lark Integration
Full-featured channel plugin via WebSocket, including:
- DM and group chat with streaming responses
- Document CRUD (create, read, update docs/sheets/wiki)
- Calendar and task management
- Bitable (database) operations
- Voice messaging (Edge TTS + MiniMax TTS + FFmpeg Opus encoding)
- OAuth-based user authorization
- Interactive card rendering

### Self-Evolution System
- **Skill self-assessment** across 10 cybersecurity domains (40+ sub-categories)
- **Error-driven learning** — every mistake logged with root cause and prevention rules
- **Daily learning report** — automated cron job at 22:00 CST
- **Long-term memory** — persistent MEMORY.md + daily journals + learning logs

### Multi-Model Routing
13 GLM-series models configured with intelligent routing:
- GLM-5.1 / GLM-5 / GLM-5-turbo — primary reasoning models
- GLM-4.7 / 4.7-flash / 4.7-flashx — balanced cost/performance
- GLM-4.6 / 4.6v / 4.5 / 4.5-air / 4.5-flash / 4.5v — specialized tasks
- Prompt caching enabled (`cacheRetention: "long"`) for cost reduction

### Security
- Ed25519 keypair device authentication
- DM/group allowlist for message gating
- Dangerous node commands blocked (camera, screen recording, SMS, etc.)
- Agent red lines: no data exfiltration, no unauthorized external actions

## Project Structure

```
openclaw/
├── .openclaw/
│   ├── workspace/             # Main agent workspace (SOUL.md, MEMORY.md, etc.)
│   ├── workspace-coder/       # Coder agent workspace
│   ├── workspace-security/    # Security agent workspace
│   └── workspace-social/      # Social agent workspace
├── extensions/
│   └── openclaw-lark/         # Feishu/Lark channel plugin
│       ├── index.js           # Plugin entry point
│       ├── src/               # Channel, tools, messaging, cards
│       └── skills/            # 10 Feishu operation skills
├── skills/
│   ├── skill-creator/         # AI-driven skill creation & evaluation
│   ├── token-optimization/    # Token cost reduction guide
│   └── token-saver/           # Model-aware compression tool
├── cron/                      # Scheduled jobs
├── canvas/                    # Interactive HTML canvas UI
├── completions/               # Shell completions (bash/zsh/fish/PowerShell)
└── gateway.cmd                # Windows gateway launcher
```

## Agent Workspaces

Each agent workspace contains self-defined personality and knowledge files:

| File | Purpose |
|------|---------|
| `SOUL.md` | Agent's mission, personality, tool permissions, behavioral boundaries |
| `IDENTITY.md` | Agent identity card (name, role) |
| `MEMORY.md` | Long-term curated memory |
| `AGENTS.md` | Runtime behavioral rules |
| `USER.md` | User profile and preferences |
| `.learnings/` | Learning logs and error records |

## Tech Stack

- **Runtime**: Node.js >= 22
- **LLM**: Zhipu AI GLM series (OpenAI-compatible API)
- **Messaging**: Feishu/Lark Open API (WebSocket)
- **Storage**: SQLite (sessions, tasks, flows, memory)
- **TTS**: Edge TTS + MiniMax TTS + FFmpeg
- **Browser**: Playwright + Chromium (headless)
- **Auth**: Ed25519 keypair + Token

## Getting Started

### Prerequisites
- Node.js >= 22
- OpenClaw CLI (`npm install -g openclaw`)
- Zhipu AI API key
- Feishu developer account (optional, for Lark integration)

### Setup
```bash
# Clone the repository
git clone https://github.com/DarkWebHunter99/pipixia-security.git
cd pipixia-security

# Run OpenClaw gateway
./gateway.cmd
```

### Configuration
Copy `openclaw.json.bak` to `openclaw.json` and fill in your own credentials:
- Zhipu AI API key
- Feishu app ID and secret
- TTS provider keys

## License

This project is licensed under the MIT License. The `openclaw-lark` plugin is licensed under its own license (see `extensions/openclaw-lark/LICENSE`).
