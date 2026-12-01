#!/usr/bin/env bash
# .agents/skills(Codex 원본)를 .claude/skills(Claude Code)로 그대로 복사한다.
# 스킬을 고친 뒤 커밋 전에 한 번 실행한다. 심볼릭 링크는 Windows zip에서 깨져서 복사로 둔다.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf .claude/skills
mkdir -p .claude
cp -R .agents/skills .claude/skills
echo "synced: $(ls .claude/skills | tr '\n' ' ')"
