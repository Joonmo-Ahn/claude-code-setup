# skills/

커스텀 **스킬**을 보관한다. 배포되면 `~/.claude/skills/<name>/SKILL.md` 로 들어가고,
v2.1.3(2026-01-24) 병합 이후 슬래시 명령어와 **같은 체계**로 동작한다 — `/name` 으로 부를 수 있고,
기본값에선 `description` 을 보고 모델이 **자동 발동**할 수도 있다.

## 디렉터리 구조

```
skills/
└── <스킬이름>/
    ├── SKILL.md        # 필수. frontmatter + 본문 지침
    └── (보조 파일)      # 선택. 스크립트·레퍼런스 등
```

## SKILL.md 형식

```markdown
---
description: 언제·무엇에 쓰는 스킬인지 한 문장 (모델의 자동 발동 판단에 쓰임)
argument-hint: [입력 힌트]            # 선택
disable-model-invocation: true        # 선택. 자동 발동 차단 (명시 호출만)
user-invocable: false                 # 선택. /name 직접 호출 차단 (자동 발동만)
---

본문 지침…
```

## 발동 방식 규약

명령어와 동일하다. 의도를 frontmatter 로 **명시**한다.

| frontmatter | 사용자 `/name` | 모델 자동 발동 |
|-------------|:---:|:---:|
| (기본값) | O | O |
| `disable-model-invocation: true` | O | **X** |
| `user-invocable: false` | X | O |

자동 발동을 막는 **유일하게 신뢰 가능한 방법**은 `disable-model-invocation: true` 다
(좁은 description 만으론 부족 — 모델이 의미로 판단하므로). 배경: `docs/slash-commands-and-skills.md`.

## 외부 스킬

직접 작성하지 않은 외부 스킬(예: `humanizer`)은 여기 복사하지 않고, **출처·버전·갱신법**을
`docs/external-skills.md` 에 기록한다.
