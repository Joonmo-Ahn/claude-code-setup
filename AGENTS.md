# AGENTS.md

이 파일은 이 저장소에서 작업하는 AI 코딩 에이전트(Claude Code, Codex, Antigravity 등)에게
지침을 제공한다. `AGENTS.md` 가 단일 원본이며, `CLAUDE.md` 는 이 파일을 가리키는 심볼릭 링크다
(자세한 구성은 `docs/multi-tool-agent-config.md` 참고).

## 이 레포의 성격

빌드·테스트가 있는 애플리케이션이 아니라, **Claude Code 자체를 설정하는 파일 모음**이다.
여기 든 파일들은 `~/.claude/` 로 복사되어야 실제로 동작한다 — 이 레포 안에서는 활성화되지 않는다.
따라서 "이 레포에서 코드를 실행한다"가 아니라 "설정 산출물을 작성·검증해 배포한다"가 작업 모델이다.

배포 흐름 (`install.sh` 가 멱등 배포):
```bash
./install.sh                                  # ~/.claude 로 commands·skills·agents 일괄 배포
CLAUDE_CONFIG_DIR=~/.claude-1 ./install.sh    # 다른 계정으로 배포 (멀티 계정)
# settings.local.json / settings.json 은 계정마다 달라 자동 배포하지 않는다 — 필요한 부분만 직접 병합
```

레포가 관리하는 산출물 전체 목록은 `INDEX.md` 에 한 줄씩 정리돼 있다. 새 산출물을 추가하면
`INDEX.md` 에도 한 줄 더한다(세부 변경 사유는 git 커밋 메시지가 담당).

## 슬래시 명령어 (`commands/`)

세 명령어 모두 **같은 5개 코딩 원칙**(간결함 / 핵심만 / 실행 순서대로 + 충실한 설명 /
참고 형식 존중 / 최신 AI·에이전트 원칙)을 공유하며, **"얼마나 짧게 쪼개는가" 한 축에서만 다르다.**
새 변형을 추가하거나 기존 것을 고칠 때 이 세 가지의 경계를 흐리지 않는 것이 핵심이다.

| 명령어 | 분량 축에서의 위치 |
|--------|-------------------|
| `/jupyter-jm` | 실제 노트북처럼 "셀 1·2·3…"로 **쪼개어** 작성 |
| `/short-jm`   | 주피터 셀 하나 크기로 제한하되 **쪼개지는 않음** |
| `/code-jm`    | 셀 크기에 억지로 맞추지 않고 **자연스럽게 최대한 간결** |

명령어 파일 형식: frontmatter(`description`, `argument-hint`, `disable-model-invocation`) +
본문 지침 + 끝에 `$ARGUMENTS`. v2.1.3(2026-01-24)부터 슬래시 명령어와 스킬은 하나의
시스템으로 병합되어, 기본값에서는 `description` 기반으로 모델이 **자동 발동**할 수 있다.
이 세 명령어는 `disable-model-invocation: true` 로 자동 발동을 차단해, 사용자가
`/code-jm` 처럼 **명시 호출할 때만** 적용된다. 배경은 `docs/slash-commands-and-skills.md` 참고.

## 스킬 (`skills/`) · 서브에이전트 (`agents/`)

- **스킬** (`skills/<name>/SKILL.md`): v2.1.3 병합 이후 슬래시 명령어와 **같은 체계**다 — `/name`
  호출 + 기본값에선 자동 발동 가능. 발동 의도는 frontmatter(`disable-model-invocation`,
  `user-invocable`)로 명시한다. 작성 규약은 `skills/README.md`.
- **서브에이전트** (`agents/<name>.md`): 전용 도구·프롬프트를 가진 위임 대상. `description` 첫
  문장이 위임 트리거이고, `tools` 는 최소 권한으로 준다. 작성 규약은 `agents/README.md`.
- **외부 스킬**(직접 작성 아님, 예: `humanizer`)은 레포에 복사하지 않고 출처·버전을
  `docs/external-skills.md` 에 기록한다.

## settings (`settings.local.json` · `settings.template.json`)

`settings.local.json` 은 `permissions.allow` 목록만 담는다. 자동 허용할 도구 패턴(`Bash(gh pr:*)` 등)을
추가하는 곳. 권한 목록만 들어 민감 정보가 아니므로 커밋한다 (어떤 `.gitignore` 규칙도 이 파일을
제외하지 않는다 — `*.local` 은 이름이 `.local` 로 끝나는 파일에만 매칭되며, `settings.local.json` 은
`.json` 으로 끝난다).

`settings.template.json` 은 메인 `settings.json`(theme·model·env·hooks·statusLine 등)의 **민감값 제거
템플릿**이다. 주석(`//` 키)을 포함하므로 그대로 복사하지 말고, 필요한 키만 골라 실제 `settings.json` 에
병합한다. **토큰·oauthAccount·apiKey 등은 절대 이 레포에 커밋하지 않는다.**

## 불변 제약

- 이 레포는 **public** 이다. 토큰·API 키·세션 기록(`history.jsonl`, `sessions/` 등)은 절대 커밋하지 않는다.
  `.gitignore` 가 흔한 민감 파일을 차단하지만, 새로운 형태의 비밀값은 커밋 전 직접 확인한다.
- 앞으로 추가될 에이전트·하네스 설정도 같은 "작성 → `~/.claude/` 배포" 모델을 따른다.
