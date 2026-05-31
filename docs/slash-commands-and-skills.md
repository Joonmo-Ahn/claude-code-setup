# 슬래시 명령어와 스킬: 병합·자동 발동·차단 방법

(Claude Code 공식 문서 기준 조사 결과. 출처는 문서 하단.)

## 핵심 요약

- **슬래시 명령어와 스킬은 v2.1.3 (2026-01-24)에 하나의 시스템으로 병합되었다.**
  `.claude/commands/<name>.md` 와 `.claude/skills/<name>/SKILL.md` 는 둘 다 `/name` 을
  만들고 동일하게 동작한다. 기존 `commands/` 파일은 그대로 계속 작동한다.
- 그래서 커스텀 슬래시 명령어도 `/skills` 목록에 함께 나타난다 — 버그가 아니라 같은 체계이기 때문이다.
- **병합 이후, 슬래시 명령어도 기본값에서는 모델이 `description` 을 보고 자동 발동할 수 있다.**
  (병합 이전의 "명령어는 자동 발동 안 함"은 더 이상 맞지 않는다.)

## 발동 방식 제어 (frontmatter)

| frontmatter | 사용자가 호출 | 모델이 자동 호출 |
|-------------|:---:|:---:|
| (기본값) | O | O |
| `disable-model-invocation: true` | O | **X** |
| `user-invocable: false` | X | O |

- **자동 발동을 막는 유일한 신뢰 가능한 방법은 `disable-model-invocation: true`** 이다.
  `description` 을 좁게/모호하게 쓰는 것은 신뢰할 수 있는 수단이 아니다 (모델이 의미로 판단하므로).
- `disable-model-invocation: true` 는 해당 스킬의 description 을 모델 컨텍스트와 자동 발동
  목록에서 제거하고, 서브에이전트 프리로드도 막는다. `/name` 직접 호출은 그대로 가능하다.

## `description` 필드의 역할

- 단순 라벨이 아니다. 세션 시작 시 모델 컨텍스트에 로드되어 **언제 이 스킬을 쓸지** 판단하는 데 쓰인다.
- `description` + `when_to_use` 합산 텍스트는 목록에서 1,536자에서 잘린다(컨텍스트 절약).

## 이 레포의 코딩 스타일 명령어에 적용한 결정

`commands/code-jm.md`, `short-jm.md`, `jupyter-jm.md` 세 개는 모두
`disable-model-invocation: true` 를 설정했다. 의도는 **"내가 `/명령` 으로 부를 때만 적용,
원치 않을 때 자동으로 끼어들지 않음"** 이다. 실제로 설정 직후 세 명령어는 모델의 스킬
목록에서 사라졌고(자동 발동 불가), `/code-jm` 등 명시 호출은 그대로 동작한다.

## 버전

- 병합: **v2.1.3 (2026-01-24)** — 변경 로그 "Merged slash commands and skills"
- 조사 시점 최신: v2.1.158+ (2026-05)

## 출처

- Claude Code Skills 공식 문서: https://code.claude.com/docs/en/skills.md
- 변경 로그: https://code.claude.com/docs/en/changelog.md
- GitHub Issue #17578 (병합 관련): https://github.com/anthropics/claude-code/issues/17578
