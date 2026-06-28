#!/usr/bin/env bash
# claude-code-setup 산출물을 ~/.claude (또는 CLAUDE_CONFIG_DIR)로 멱등 배포한다.
#
# 사용법:
#   ./install.sh                          # 메인 계정(~/.claude)로 배포
#   CLAUDE_CONFIG_DIR=~/.claude-1 ./install.sh   # 다른 계정으로 배포
#
# 멱등: 여러 번 실행해도 결과가 같다. 명령어·스킬·에이전트를 일괄 복사한다.
# settings 류는 계정마다 다를 수 있어 자동 덮어쓰지 않고 안내만 한다.

set -euo pipefail

# 이 스크립트가 있는 디렉터리(레포 루트) 기준으로 동작 — 어디서 실행하든 OK
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

echo "레포:   $REPO_DIR"
echo "배포처: $DEST"
echo

mkdir -p "$DEST/commands" "$DEST/skills" "$DEST/agents"

# 각 디렉터리 내용을 복사. 디렉터리 안내용 README.md 는 배포 대상이 아니므로 제외한다.
copy_dir() {
  local name="$1"
  if [ -d "$REPO_DIR/$name" ]; then
    # README.md 를 뺀 나머지를 복사 (스킬은 <name>/SKILL.md 구조라 하위 디렉터리째 복사)
    find "$REPO_DIR/$name" -mindepth 1 -maxdepth 1 ! -name 'README.md' -exec cp -R {} "$DEST/$name/" \;
    echo "✓ $name/ → $DEST/$name/"
  fi
}

copy_dir commands
copy_dir skills
copy_dir agents

echo
echo "참고: settings.json / settings.local.json 은 자동 배포하지 않았다."
echo "      필요한 부분만 $DEST 의 해당 파일에 직접 병합하라."
echo "      (권한·hooks·env 는 계정마다 다를 수 있어 덮어쓰면 위험)"
echo "      템플릿: $REPO_DIR/settings.template.json"
echo
echo "완료."
