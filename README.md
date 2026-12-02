# Nakama AI Skill

Auto-updated [Nakama](https://heroiclabs.com/nakama/) documentation index for AI coding assistants.

Uses the open [Agent Skills](https://agentskills.io) standard (SKILL.md). Works with **33+ AI coding assistants** including Claude Code, Cursor, Windsurf, GitHub Copilot, OpenAI Codex, Gemini CLI, Amp, OpenCode, Cline, Aider, Goose, Roo Code, and [many more](https://agentskills.io/clients).

The page index is **auto-generated** daily from the official [Heroic Labs docs index](https://heroiclabs.com/docs/llms.txt) via GitHub Actions.

## Install

### Quick start

Clone into whichever directory your AI tool reads context from:

```bash
# Cursor
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .cursor/skills/nakama

# Windsurf
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .windsurf/skills/nakama

# GitHub Copilot
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .github/skills/nakama

# Cline
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .cline/skills/nakama

# Claude Code (global, all projects)
git clone https://github.com/marceloeatworld/nakama-ai-skill.git ~/.claude/skills/nakama

# Claude Code (project-local)
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .claude/skills/nakama

# OpenCode
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .opencode/skills/nakama

# Aider
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .aider/skills/nakama

# Amp
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .amp/skills/nakama

# Gemini CLI
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .gemini/skills/nakama

# OpenAI Codex
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .agents/skills/nakama

# Cross-agent standard (works with any Agent Skills compatible tool)
git clone https://github.com/marceloeatworld/nakama-ai-skill.git .agents/skills/nakama
```

### With the install script

```bash
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --claude
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --cursor
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --windsurf
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --copilot
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --opencode
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --amp
curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash -s -- --custom /path/you/want
```

Run `./install.sh --help` for all options.

## Update

```bash
git -C <install-path> pull
```

GitHub Actions refreshes the page index every day, so `git pull` picks up new and moved pages.

## What it covers

| Category | Topics |
|----------|--------|
| **Getting started** | Docker Compose install, configuration, Nakama Console, architecture, upgrading, release notes |
| **Multiplayer** | Client-relayed and authoritative matches, matchmaker, match listing, query syntax, lobbies, skill-based matchmaking, parties, dedicated game servers |
| **Server framework** | Go, TypeScript and Lua runtimes, function references, match handler API, RPCs, hooks, streams, testing |
| **Client libraries** | Godot 4 and 3, Unity, Unreal, JavaScript, and the other official clients |
| **Players and social** | Authentication, sessions, accounts, friends, groups, chat, status, notifications, leaderboards, tournaments, storage, in-app purchase validation |
| **Operations** | Deployment, metrics, benchmarks, API access control |

All 140+ Nakama pages are listed in `references/pages.md`.

## How it works

```
User asks about Nakama
        |
        v
AI picks the page from SKILL.md or references/pages.md
        |
        v
AI fetches <page>/llm.md from heroiclabs.com
        |
        v
Answer from the current official docs, in the user's runtime (Go, TypeScript or Lua)
```

Heroic Labs publishes every docs page as clean Markdown at `<page URL>/llm.md`. This skill **does not copy the docs**: it holds a routing table (`SKILL.md`), a list of page titles and links (`references/pages.md`) and a short quick reference. The AI always reads the live page, so answers follow the docs as Heroic Labs updates them.

The quick reference in `SKILL.md` covers running a local server, the Godot 4 client (connect, matchmaker, match state) and registering an authoritative match in TypeScript. It was checked against the docs and the [nakama-godot](https://github.com/heroiclabs/nakama-godot) source. One example: the official Godot guide writes `match.id`, but the client's field is `match_id`, and `match` is a reserved word in GDScript.

## How the index stays up to date

A [GitHub Actions workflow](.github/workflows/update-index.yml) runs daily:

1. Downloads `https://heroiclabs.com/docs/llms.txt` and keeps the Nakama section
2. Reads the latest Nakama server release from the tags of `heroiclabs/nakama`
3. Writes `references/pages.md`, grouped by docs section
4. Fails if any page that `SKILL.md` links to is gone from the index, so the routing table never points at a dead page
5. If anything changed, commits and pushes

You can also regenerate manually:

```bash
bash scripts/generate-index.sh
```

## Structure

```
nakama-ai-skill/
├── SKILL.md                              # Main instruction file (topic -> docs page map, quick reference)
├── install.sh                            # Multi-tool install script
├── scripts/
│   └── generate-index.sh                 # Fetches llms.txt and generates the page index
├── .github/workflows/
│   └── update-index.yml                  # Daily auto-update from heroiclabs.com
└── references/
    ├── .index-version                    # Latest Nakama release and page count
    └── pages.md                          # Every Nakama docs page: title and llm.md link
```

## Compatibility

Built on the open [Agent Skills](https://agentskills.io) standard (SKILL.md). Compatible with [33+ AI coding tools](https://agentskills.io/clients):

| Tool | Install path |
|------|-------------|
| **Cross-agent standard** | `.agents/skills/nakama` |
| Claude Code (global) | `~/.claude/skills/nakama` |
| Claude Code (project) | `.claude/skills/nakama` |
| Cursor | `.cursor/skills/nakama` |
| Windsurf | `.windsurf/skills/nakama` |
| GitHub Copilot / VS Code | `.github/skills/nakama` |
| OpenAI Codex | `.agents/skills/nakama` |
| Gemini CLI | `.gemini/skills/nakama` |
| Amp | `.amp/skills/nakama` |
| OpenCode | `.opencode/skills/nakama` |
| Cline | `.cline/skills/nakama` |
| Aider | `.aider/skills/nakama` |
| Goose | `.goose/skills/nakama` |
| Roo Code | `.roo/skills/nakama` |

For tools not listed, clone into whichever directory your tool reads context/rules from.

The AI tool needs web access to fetch the `llm.md` pages.

## Examples

```
> Set up a local Nakama server with Docker Compose
> Connect my Godot 4 game to Nakama and join a match through the matchmaker
> Write an authoritative match handler in TypeScript for a 2-8 player game
> How do I list open matches filtered by game mode?
> Add a weekly leaderboard that resets every Monday
> What config keys do I have to change before going to production?
> How do I validate Google Play purchases on the server?
```

## Credits

- [Nakama](https://github.com/heroiclabs/nakama) by [Heroic Labs](https://heroiclabs.com/), open source under Apache 2.0
- [Nakama documentation](https://heroiclabs.com/docs/nakama/) by Heroic Labs. This repository only links to it.
