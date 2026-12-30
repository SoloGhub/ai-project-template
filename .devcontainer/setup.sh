#!/usr/bin/env bash
# بيسطّب Claude Code وCodex وبلجن Codex أول مرة الـ Codespace يتعمل، وبعد كل Rebuild.
# ينفع يتشغّل تاني في أي وقت عشان يحدّث البرامج: bash .devcontainer/setup.sh
set -euo pipefail

claude_dir="${CLAUDE_CONFIG_DIR:-/workspaces/.ai-login/claude}"
codex_dir="${CODEX_HOME:-/workspaces/.ai-login/codex}"
export CLAUDE_CONFIG_DIR="$claude_dir" CODEX_HOME="$codex_dir"

# 1) مكان اللوجن: بره الريبو، وإنت بس اللي تقراه.
base="$(dirname "$claude_dir")"
[ -d "$base" ] || mkdir -p "$base" 2>/dev/null || sudo install -d -o "$(id -un)" -g "$(id -gn)" "$base"
mkdir -p "$claude_dir" "$codex_dir"
chmod 700 "$base" "$claude_dir" "$codex_dir"

# المسارات المعتادة توصل لنفس المكان، عشان أي أداة بتدوّر في ~/.claude أو ~/.codex.
link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then mv "$2" "$2.old.$(date +%s)"; fi
  ln -sfn "$1" "$2"
}
link "$claude_dir" "$HOME/.claude"
link "$codex_dir" "$HOME/.codex"

# 2) البرامج. bubblewrap هو اللي Codex بيعزل بيه الأوامر على Linux.
if ! command -v bwrap >/dev/null; then
  sudo apt-get update -qq || true
  sudo apt-get install -y -qq bubblewrap || echo "تنبيه: bubblewrap ما اتسطبش."
fi
npm install -g --no-fund --no-audit @anthropic-ai/claude-code@latest @openai/codex@latest

# 3) بلجن Codex جوه Claude Code.
claude plugin marketplace add openai/codex-plugin-cc || claude plugin marketplace update openai-codex
claude plugin install codex@openai-codex

bash "$(dirname "$0")/check.sh"
