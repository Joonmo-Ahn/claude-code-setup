# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 이 레포의 성격

빌드·테스트가 있는 애플리케이션이 아니라, **Claude Code 자체를 설정하는 파일 모음**이다.
여기 든 파일들은 `~/.claude/` 로 복사되어야 실제로 동작한다 — 이 레포 안에서는 활성화되지 않는다.
따라서 "이 레포에서 코드를 실행한다"가 아니라 "설정 산출물을 작성·검증해 배포한다"가 작업 모델이다.

배포 흐름:
```bash
cp commands/*.md ~/.claude/commands/        # 슬래시 명령어 활성화
# settings.local.json 은 ~/.claude/settings.local.json 에 필요한 부분만 병합
```

## 슬래시 명령어 (`commands/`)

세 명령어 모두 **같은 5개 코딩 원칙**(간결함 / 핵심만 / 실행 순서대로 + 충실한 설명 /
참고 형식 존중 / 최신 AI·에이전트 원칙)을 공유하며, **"얼마나 짧게 쪼개는가" 한 축에서만 다르다.**
새 변형을 추가하거나 기존 것을 고칠 때 이 세 가지의 경계를 흐리지 않는 것이 핵심이다.

| 명령어 | 분량 축에서의 위치 |
|--------|-------------------|
| `/jupyter-jm` | 실제 노트북처럼 "셀 1·2·3…"로 **쪼개어** 작성 |
| `/short-jm`   | 주피터 셀 하나 크기로 제한하되 **쪼개지는 않음** |
| `/code-jm`    | 셀 크기에 억지로 맞추지 않고 **자연스럽게 최대한 간결** |

명령어 파일 형식: frontmatter(`description`, `argument-hint`) + 본문 지침 + 끝에 `$ARGUMENTS`.
이들은 **명시 호출 시에만** 적용되며 자동 발동하지 않는다 (스킬과의 핵심 차이).

## settings.local.json

`permissions.allow` 목록만 담는다. 자동 허용할 도구 패턴(`Bash(gh pr:*)` 등)을 추가하는 곳.
민감 정보가 아니라 안전하므로 `.gitignore`의 `*.local` 규칙에서 예외 처리되어 추적된다.

## 불변 제약

- 이 레포는 **public** 이다. 토큰·API 키·세션 기록(`history.jsonl`, `sessions/` 등)은 절대 커밋하지 않는다.
  `.gitignore` 가 흔한 민감 파일을 차단하지만, 새로운 형태의 비밀값은 커밋 전 직접 확인한다.
- 앞으로 추가될 에이전트·하네스 설정도 같은 "작성 → `~/.claude/` 배포" 모델을 따른다.
