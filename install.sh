#!/usr/bin/env bash
# Instaluje skill humanizer do Claude Code (i Antigravity, jeśli jest) i włącza go na stałe.
# Użycie: curl -fsSL https://raw.githubusercontent.com/qwerpik/humanizer/main/install.sh | bash
set -euo pipefail

repo="https://github.com/qwerpik/humanizer.git"
claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
skill_dir="$claude_dir/skills/humanizer"
rules="$claude_dir/CLAUDE.md"

command -v git >/dev/null || { echo "Brak gita. Zainstaluj git i uruchom ponownie." >&2; exit 1; }
mkdir -p "$claude_dir/skills"

if [ -d "$skill_dir/.git" ]; then
  git -C "$skill_dir" pull --ff-only -q
  echo "Zaktualizowano: $skill_dir"
else
  if [ -e "$skill_dir" ]; then
    mv "$skill_dir" "$skill_dir.bak.$(date +%s)"
    echo "Stary folder przeniesiony do kopii zapasowej."
  fi
  git clone -q --depth 1 "$repo" "$skill_dir"
  echo "Zainstalowano: $skill_dir"
fi

if ! grep -q "humanizer:start" "$rules" 2>/dev/null; then
  cat >> "$rules" <<'RULE'

<!-- humanizer:start -->
# Humanizer (zawsze włączony)

Każdy tekst dla ludzi (maile, pisma, wnioski, reklamacje, posty, dokumenty) piszesz według skilla `humanizer`: bez myślników (— i –), bez typowych zwrotów AI, z polskimi zasadami z §27. Przy pisaniu oddajesz od razu gotowy tekst. Gdy wkleję tekst do poprawy, przepuść go przez cały skill. Kodu, komend i ścieżek nie ruszasz.
<!-- humanizer:end -->
RULE
  echo "Dodano stałą regułę do $rules"
else
  echo "Reguła w $rules już jest."
fi

# Antigravity (Google): skill globalny + reguła zawsze włączona
gem="${GEMINI_DIR:-$HOME/.gemini}"
if [ -d "$gem" ]; then
  mkdir -p "$gem/config/skills"
  ln -sfn "$skill_dir" "$gem/config/skills/humanizer"
  if ! grep -q "humanizer:start" "$gem/GEMINI.md" 2>/dev/null; then
    cat >> "$gem/GEMINI.md" <<'RULE'

<!-- humanizer:start -->
# Humanizer (zawsze włączony)

Każdy tekst dla ludzi (maile, pisma, wnioski, reklamacje, posty, dokumenty) piszesz według skilla `humanizer` (~/.gemini/config/skills/humanizer/SKILL.md): bez myślników (— i –), bez typowych zwrotów AI, z polskimi zasadami z §27. Przy pisaniu oddajesz od razu gotowy tekst. Gdy wkleję tekst do poprawy, przepuść go przez cały skill. Kodu, komend i ścieżek nie ruszasz.
<!-- humanizer:end -->
RULE
  fi
  echo "Antigravity: skill w $gem/config/skills/humanizer, reguła w $gem/GEMINI.md"
fi

echo "Gotowe. Otwórz nową sesję Claude Code albo Antigravity."
