# Build & Market with AI

모두의 창업 NEXT ROUND 2026 DAY 4 실습 저장소입니다. 하루 동안 우리 팀의 고객 문제를 정리하고, 랜딩페이지를 만들어 공개하고, 그 페이지로 사람을 데려올 콘텐츠와 측정, 반복 업무 자동화까지 이어서 만듭니다.

진행: 셀피쉬클럽 신주혜

## 시작하기

1. 바탕화면에 우리 팀 이름으로 빈 폴더를 만듭니다.
2. ChatGPT 데스크톱 앱에서 **Codex**를 고르고, 그 폴더를 엽니다.
3. 입력창에 아래 문장을 붙여 넣습니다. 인터넷 접속 허용 창이 뜨면 「허용」을 누릅니다.

```
https://github.com/selfishclub/build-market-ai 를 git 없이 ZIP으로 받아서 이 폴더에 풀어 줘. 그다음 AGENTS.md를 읽고 오늘 실습을 시작해 줘.
```

안 되면 이 페이지 위쪽 초록색 **Code** 버튼 → **Download ZIP**으로 받아 압축을 풀고, 그 폴더를 Codex에서 연 뒤 「AGENTS.md를 읽고 오늘 실습을 시작해 줘.」를 붙여 넣습니다.

Claude를 쓰시면 Claude 데스크톱 앱의 Code 탭에서 이 폴더를 열고 같은 문장을 붙여 넣으면 됩니다.

## 오늘의 흐름

| 순서 | 블록 | 스킬 | 남는 것 |
|---|---|---|---|
| 1 | 창업팀 코어 | `startup-core` | `my-team/core.md` |
| 2 | 가상 고객 인터뷰 | `virtual-customer-feedback-qa` | `my-team/research/virtual-customers.md` |
| 2+ | (선택) 스레드 · 트렌드 참고 | `trend-research` | `my-team/research/trend.md` |
| 3 | 랜딩 만들고 공개 → 가상 고객 5초 테스트 | `landing-build` | 랜딩 URL, `my-team/landing/` |
| 4 | 콘텐츠 | `content-os` | `my-team/content/` |
| 5 | 측정 | `measure-loop` | `my-team/measure/` |
| 6 | 운영 OS | `ops-os-prd` | `my-team/ops/` |

모든 블록은 1번에서 만든 `my-team/core.md`를 읽고 이어집니다. 코어가 바뀌면 뒤의 결과물도 다시 맞춥니다.

## 폴더 안내

| 위치 | 내용 |
|---|---|
| `AGENTS.md` | AI가 읽는 진행 순서와 규칙 |
| `.agents/skills/` | Codex용 스킬 7개 |
| `.claude/skills/` | Claude Code용 스킬 7개(내용은 같습니다) |
| `my-team/` | 우리 팀 결과물이 쌓이는 곳 |
| `examples/` | 가상 팀으로 미리 만든 예시 |

## 이용 안내

가상 고객 스킬(`virtual-customer-feedback-qa`)은 [nvidia/Nemotron-Personas-Korea](https://huggingface.co/datasets/nvidia/Nemotron-Personas-Korea) 데이터(CC BY 4.0)를 씁니다. 원본: https://github.com/selfishclub/virtual-customer-feedback-qa


참가 팀이 자기 팀 일에 자유롭게 쓰고 고쳐도 됩니다. 스킬을 다시 배포하거나 판매하려면 셀피쉬클럽에 먼저 문의해 주세요.
