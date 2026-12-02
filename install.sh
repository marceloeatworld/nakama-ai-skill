#!/usr/bin/env bash
set -euo pipefail

# Install/update the Nakama documentation skill for AI coding assistants
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/marceloeatworld/nakama-ai-skill/main/install.sh | bash
#   # or
#   ./install.sh [--claude|--cursor|--windsurf|--copilot|--codex|--gemini|--opencode|--cline|--aider|--amp|--goose|--roo|--agents|--custom PATH]

REPO_URL="https://github.com/marceloeatworld/nakama-ai-skill.git"
SKILL_NAME="nakama"
TARGET=""

print_help() {
    cat <<'EOF'
Nakama AI Skill Installer

Usage: install.sh [OPTIONS]

Options:
  --agents        Cross-agent standard (.agents/skills/nakama)
  --claude        Claude Code (~/.claude/skills/nakama)
  --cursor        Cursor (.cursor/skills/nakama)
  --windsurf      Windsurf (.windsurf/skills/nakama)
  --copilot       GitHub Copilot (.github/skills/nakama)
  --codex         OpenAI Codex (.agents/skills/nakama)
  --gemini        Gemini CLI (.gemini/skills/nakama)
  --opencode      OpenCode (.opencode/skills/nakama)
  --cline         Cline (.cline/skills/nakama)
  --aider         Aider (.aider/skills/nakama)
  --amp           Amp (.amp/skills/nakama)
  --goose         Goose (.goose/skills/nakama)
  --roo           Roo Code (.roo/skills/nakama)
  --custom PATH   Custom path
  -h, --help      Show this help

Without options, installs to .agents/skills/nakama (cross-agent standard).

To update, just run the install script again (or git pull).
EOF
    exit 0
}

for arg in "$@"; do
    case "$arg" in
        --agents)    TARGET=".agents/skills/$SKILL_NAME" ;;
        --claude)    TARGET="$HOME/.claude/skills/$SKILL_NAME" ;;
        --cursor)    TARGET=".cursor/skills/$SKILL_NAME" ;;
        --windsurf)  TARGET=".windsurf/skills/$SKILL_NAME" ;;
        --copilot)   TARGET=".github/skills/$SKILL_NAME" ;;
        --codex)     TARGET=".agents/skills/$SKILL_NAME" ;;
        --gemini)    TARGET=".gemini/skills/$SKILL_NAME" ;;
        --opencode)  TARGET=".opencode/skills/$SKILL_NAME" ;;
        --cline)     TARGET=".cline/skills/$SKILL_NAME" ;;
        --aider)     TARGET=".aider/skills/$SKILL_NAME" ;;
        --amp)       TARGET=".amp/skills/$SKILL_NAME" ;;
        --goose)     TARGET=".goose/skills/$SKILL_NAME" ;;
        --roo)       TARGET=".roo/skills/$SKILL_NAME" ;;
        --custom)    ;; # next arg will be the path
        --help|-h)   print_help ;;
        *)
            if [[ -z "$TARGET" ]]; then
                TARGET="$arg"
            else
                echo "Unknown option: $arg"
                exit 1
            fi
            ;;
    esac
done

# Default: cross-agent standard
if [[ -z "$TARGET" ]]; then
    TARGET=".agents/skills/$SKILL_NAME"
fi

echo "==> Installing Nakama documentation skill"
echo "    Target: $TARGET"

if [[ -d "$TARGET/.git" ]]; then
    echo "==> Updating existing installation..."
    git -C "$TARGET" pull --quiet
else
    echo "==> Cloning repository..."
    mkdir -p "$(dirname "$TARGET")"
    rm -rf "$TARGET"
    git clone --quiet "$REPO_URL" "$TARGET"
fi

echo "==> Verifying..."
if [[ -f "$TARGET/SKILL.md" ]]; then
    echo "    SKILL.md: OK"

    if [[ -f "$TARGET/references/.index-version" ]]; then
        nakama="" pages=""
        # shellcheck source=/dev/null
        source "$TARGET/references/.index-version"
        echo "    Page index: $pages pages (latest Nakama release $nakama)"
    fi
else
    echo "    ERROR: SKILL.md not found!"
    exit 1
fi

echo ""
echo "==> Done!"
echo ""
echo "Update later:  git -C $TARGET pull"
echo "Regenerate:    bash $TARGET/scripts/generate-references.sh"
