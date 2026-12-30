#!/usr/bin/env bash
# بيقول إيه متسطب ومين داخل بحسابه. مش بيغيّر حاجة ومش بيطبع أي مفتاح.
row() { printf '%-14s %s\n' "$1" "$2"; }

row "Claude Code" "$(claude --version 2>/dev/null || echo 'مش متسطب')"
row "Codex" "$(codex --version 2>/dev/null || echo 'مش متسطب')"
row "Codex plugin" "$(claude plugin list 2>/dev/null | grep -A1 'codex@openai-codex' | grep -oE 'Version: .*' || echo 'مش متسطب')"
if codex sandbox -- true >/dev/null 2>&1; then row "Codex sandbox" "شغال"; else row "Codex sandbox" "مش شغال"; fi
if claude auth status >/dev/null 2>&1; then row "Claude login" "تمام"; else row "Claude login" "محتاج لوجن: bash .devcontainer/login.sh"; fi
if codex login status >/dev/null 2>&1; then row "Codex login" "تمام"; else row "Codex login" "محتاج لوجن: bash .devcontainer/login.sh"; fi
