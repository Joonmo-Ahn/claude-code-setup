# 멀티 도구 에이전트 설정: AGENTS.md 단일 원본 + 심볼릭 링크

여러 AI 코딩 도구(Claude Code, Codex, Antigravity 등)는 프로젝트 지침을
각자 **다른 파일 이름**으로 찾는다. 같은 내용을 여러 파일에 중복 유지하지 않기 위해,
**`AGENTS.md` 하나를 원본**으로 두고 나머지 이름은 그것을 가리키는 **심볼릭 링크**로 만든다.

## 어떤 도구가 어떤 파일을 읽는가

| 도구 | 읽는 파일 | 우리 구성에서 |
|------|-----------|---------------|
| Codex (OpenAI) | `AGENTS.md` | 원본을 직접 읽음 (조치 불필요) |
| Antigravity (Google) | `AGENTS.md` → `GEMINI.md` → 기본값 | 원본을 직접 읽음 (조치 불필요) |
| Claude Code | `CLAUDE.md` | `AGENTS.md` 를 가리키는 심링크 |

- `AGENTS.md` 는 OpenAI에서 시작해 여러 도구가 채택한 **범용 표준 이름**이다.
- Antigravity는 `AGENTS.md` 를 최우선으로 읽으며, `GEMINI.md` 는 Antigravity 전용
  오버라이드(선택)다. 오버라이드가 필요할 때만 *별도 파일*로 추가하고, 심링크로 만들지 않는다.

## 구성 결과

```
AGENTS.md            # 원본. 편집은 여기서만. Codex·Antigravity 가 직접 읽음
CLAUDE.md -> AGENTS.md   # Claude Code 전용 별칭(심볼릭 링크)
```

## 재현 절차

```bash
# 1. 기존 CLAUDE.md 를 원본 이름으로 변경
mv CLAUDE.md AGENTS.md

# 2. CLAUDE.md 를 AGENTS.md 가리키는 심링크로 생성  (ln -s <원본> <링크이름>)
ln -s AGENTS.md CLAUDE.md

# 3. 확인: 'l' 로 시작하고 화살표가 보이면 성공
ls -l CLAUDE.md          # lrwxr-xr-x ... CLAUDE.md -> AGENTS.md

# 4. git 커밋 (심링크는 mode 120000 으로 저장되어 clone 시 복원됨)
git add AGENTS.md CLAUDE.md
git commit -m "Use AGENTS.md as source, CLAUDE.md as symlink"
git push
```

새 도구를 추가할 때: 그 도구가 읽는 파일 이름으로 심링크만 하나 더 만든다.
```bash
ln -s AGENTS.md <그_도구가_읽는_파일이름>
```

## 심볼릭 링크 명령어 레퍼런스

### `ln` — 링크 생성
```bash
ln -s <원본> <링크이름>      # 순서: cp/mv 와 같다 (원본 먼저)
ln -sf <원본> <링크이름>     # -f: 같은 이름이 이미 있어도 덮어씀
```
- `-s` = symbolic. 없으면 하드 링크가 된다(지침 파일엔 부적합).

### `ls -l` — 링크 확인
```
lrwxr-xr-x ... CLAUDE.md -> AGENTS.md
^                         ^^^^^^^^^^^^
첫 글자 l = 심링크         화살표 = 가리키는 대상
```
첫 글자: `l`=심링크, `-`=일반 파일, `d`=디렉터리.

### 기타
```bash
readlink CLAUDE.md       # 가리키는 대상만 출력: AGENTS.md
readlink -f CLAUDE.md    # 끝까지 따라간 절대 실제 경로
file CLAUDE.md           # "symbolic link to AGENTS.md"
unlink CLAUDE.md         # 링크 제거 (rm 과 사실상 동일)
rm CLAUDE.md             # 링크만 삭제, 원본 AGENTS.md 는 안전
```

### 심볼릭 vs 하드 링크
- **심볼릭(`ln -s`)**: 경로를 가리키는 이정표. 원본 삭제 시 깨짐. 디렉터리/파일시스템 경계 OK. ← 사용.
- **하드(`ln`)**: 같은 데이터에 이름 추가. 원본 삭제해도 데이터 유지. 디렉터리 불가, 동일 파일시스템 내만.

## 주의

- 원본(`AGENTS.md`)을 삭제하면 심링크(`CLAUDE.md`)는 깨진 링크(dangling)가 된다.
- Windows에서는 심링크 지원이 제한적일 수 있다(개발자 모드/권한 필요).
- 되돌리기: `rm CLAUDE.md && mv AGENTS.md CLAUDE.md`.
