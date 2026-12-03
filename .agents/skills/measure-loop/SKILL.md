---
name: measure-loop
description: 랜딩으로 들어오는 유입 · 문의 · 전환을 재는 구조를 만든다. 채널별 UTM 링크, GA4 연결, 기록표, 다음 주에 볼 숫자 하나를 정한다. "측정", "UTM", "GA 붙여 줘", "전환 보기", "5번 블록" 같은 말에 쓴다.
---

# 측정 루프

**숫자 하나를 정하고, 매주 같은 자리에서 본다.** 대시보드보다 기록표 한 장이 먼저다.

## 시작할 때

`my-team/core.md`, `my-team/landing/plan.md`(URL과 검증 가설), `my-team/content/`를 읽는다. 랜딩 URL이 없으면 3번 블록을 먼저 권한다.

## 1. 다음 주에 볼 숫자 하나

검증 가설에서 숫자 하나를 고르게 한다.
```
다음 주에 딱 하나만 본다면?
1) 리드 수 — 오퍼를 받으려고 연락처를 남긴 사람 (추천)
2) 방문 대비 신청 비율
3) 채널별 방문 수
4) 직접 말하기
```
판단 기준도 함께 적는다: 「○ 이상이면 계속, ○ 미만이면 [무엇]을 바꾼다」.

## 2. 채널별 UTM 링크 — `my-team/measure/links.csv`

규칙: 모두 영어 소문자, 띄어쓰기 대신 `-`.
| 칸 | 뜻 | 예 |
|---|---|---|
| utm_source | 어디서 | threads, instagram, linkedin, kakao |
| utm_medium | 어떤 방식 | social, ad, dm, bio |
| utm_campaign | 무슨 캠페인 | prelaunch-1203 |
| utm_content | 같은 채널 안 구분 | hook-question, hook-number |

콘텐츠 블록에서 만든 글마다 링크 하나씩 만들고, `my-team/content/` 파일의 `[링크]` 자리를 그 링크로 바꾼다. csv 열: 채널, 콘텐츠, 전체 링크.

## 3. GA4 연결

Vercel 무료 플랜의 기본 통계로는 UTM별 숫자를 볼 수 없어서 GA4를 붙인다.
1. 사용자가 https://analytics.google.com 에서 계정 · 속성 · 웹 데이터 스트림(랜딩 URL)을 만들고, **측정 ID(G-로 시작)**만 알려 주게 한다.
2. `my-team/landing/index.html`의 `<head>`에 GA4 기본 태그를 넣는다.
3. CTA 버튼 클릭을 이벤트(`cta_click`)로 보낸다.
4. 다시 공개한다(`npx vercel@latest --prod --yes`).
5. 사용자가 휴대폰으로 UTM 링크를 하나 열고, GA4 「실시간」 화면에 잡히는지 확인한다.

GA4 가입이 오늘 어려우면 건너뛰고, 신청 수는 Google 폼 응답 수로, 방문 수는 Vercel 프로젝트의 Analytics(무료로 켤 수 있음)로 본다.

## 4. 기록표 — `my-team/measure/log.csv`

열: 날짜, 채널, 방문, CTA 클릭, 신청, 메모. 오늘 날짜로 첫 줄을 채운다(지금 숫자가 0이어도 적는다).
숫자는 사용자가 GA4 · 폼에서 직접 보고 적는다. AI가 추정한 숫자를 넣지 않는다.

## 5. 주간 확인 질문 — `my-team/measure/weekly.md`

매주 같은 세 가지를 묻는 틀을 남긴다.
1. 이번 주 그 숫자는? 판단 기준과 비교하면?
2. 가장 많이 데려온 채널 · 글은?
3. 다음 주에 바꿔 볼 것 하나는?

## 끝나면

「우리 팀이 다음 주에 볼 숫자 하나」를 다른 팀과 공유하게 하고, 다음 블록으로 「6. 이어 가기」(웰컴 · 후속 메시지)를 제안한다.
