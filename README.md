# claude-code-setup

Claude Code로 연구·개발할 때 사용하는 개인 설정 모음입니다.
슬래시 명령어, 권한 설정, 그리고 앞으로 추가할 에이전트·하네스 설정을 보관합니다.

## 구성

```
claude-code-setup/
├── commands/            # 커스텀 슬래시 명령어 (~/.claude/commands/ 로 복사해 사용)
│   ├── code-jm.md       # /code-jm   — 억지로 줄이지 않되 최대한 간결·짧은 코드 스타일
│   ├── short-jm.md      # /short-jm  — 주피터 셀 하나에 들어갈 만큼 짧고 간결한 스타일
│   └── jupyter-jm.md    # /jupyter-jm— 실제 주피터 노트북 셀처럼 셀 단위로 쪼개어 작성
└── settings.local.json  # 권한 허용 목록 등 로컬 설정
```

## 사용법 (새 기기에 적용)

```bash
git clone https://github.com/Joonmo-Ahn/claude-code-setup.git
cp claude-code-setup/commands/*.md ~/.claude/commands/
# settings.local.json 은 필요한 부분만 ~/.claude/settings.local.json 에 병합
```

슬래시 명령어는 호출할 때만 적용됩니다. `/code-jm`, `/short-jm`, `/jupyter-jm` 처럼
명시적으로 부른 경우에만 해당 코드 스타일이 사용되며, 자동 발동하지 않습니다.

## 주의

이 레포는 **public** 입니다. 토큰·API 키·세션 기록 등 민감 정보는 절대 커밋하지 마세요.
`.gitignore` 가 일반적인 민감 파일을 차단하도록 설정되어 있습니다.
