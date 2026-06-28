# claude-code-setup

Claude Code로 연구·개발할 때 사용하는 개인 설정 모음입니다.
슬래시 명령어·스킬·서브에이전트·권한 설정을 한곳에서 **체계적으로 기록·배포**합니다.

작업 모델은 "이 레포에서 코드를 실행"이 아니라 **"설정 산출물을 작성·검증해 `~/.claude/` 로 배포"**입니다.
(AI 에이전트용 상세 지침은 `AGENTS.md`, 전체 산출물 목록은 `INDEX.md` 참고.)

## 구성

```
claude-code-setup/
├── AGENTS.md               # AI 에이전트 전역 지침 (단일 원본)
├── CLAUDE.md -> AGENTS.md   # Claude Code 전용 별칭 (심볼릭 링크)
├── INDEX.md                # 모든 산출물 한눈 목록 + 상태
├── install.sh              # ~/.claude(또는 CLAUDE_CONFIG_DIR)로 멱등 배포
├── settings.local.json     # 자동 허용 도구 패턴 (permissions.allow)
├── settings.template.json  # 민감값 제거한 메인 settings 템플릿
├── commands/               # 커스텀 슬래시 명령어
│   ├── code-jm.md          # /code-jm   — 억지로 줄이지 않되 최대한 간결한 코드
│   ├── short-jm.md         # /short-jm  — 주피터 셀 하나 크기로 제한
│   └── jupyter-jm.md       # /jupyter-jm— 노트북 셀 단위로 쪼개어 작성
├── skills/                 # 커스텀 스킬 (<name>/SKILL.md) — 규약은 skills/README.md
├── agents/                 # 서브에이전트 (<name>.md) — 규약은 agents/README.md
└── docs/                   # 설계 결정·조사 기록
    ├── multi-tool-agent-config.md
    ├── slash-commands-and-skills.md
    └── external-skills.md
```

## 사용법 (새 기기·새 계정에 적용)

```bash
git clone https://github.com/Joonmo-Ahn/claude-code-setup.git
cd claude-code-setup

./install.sh                                  # 메인 계정(~/.claude)로 배포
CLAUDE_CONFIG_DIR=~/.claude-1 ./install.sh    # 다른 계정으로 배포 (멀티 계정)
```

`install.sh` 는 `commands/`·`skills/`·`agents/` 를 일괄 복사한다(멱등 — 여러 번 실행해도 안전).
`settings.local.json` / `settings.json` 은 계정마다 달라 자동 배포하지 않으니, 필요한 부분만
배포처의 해당 파일에 직접 병합한다(`settings.template.json` 참고).

## 산출물 추가 워크플로

1. **작성** — `commands/`·`skills/`·`agents/` 에 새 파일. frontmatter 에 발동 의도 명시.
2. **검증** — `./install.sh` 로 배포 후 실제 세션에서 호출/위임이 의도대로 되는지 확인.
3. **기록** — `INDEX.md` 에 한 줄 추가. 비자명한 결정이면 `docs/` 에 메모(출처 포함).
4. **커밋** — 민감값 없는지 확인 후 의미 있는 메시지로 커밋·푸시.

슬래시 명령어·스킬은 `disable-model-invocation: true` 로 자동 발동을 막을 수 있다.
`/code-jm`·`/short-jm`·`/jupyter-jm` 셋은 이 설정으로 **명시 호출할 때만** 적용된다.

## 주의

이 레포는 **public** 입니다. 토큰·API 키·세션 기록 등 민감 정보는 절대 커밋하지 마세요.
`.gitignore` 가 일반적인 민감 파일을 차단하지만, 새로운 형태의 비밀값은 커밋 전 직접 확인하세요.
