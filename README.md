# verified-judge-kr

[legalize-kr](https://github.com/legalize-kr/legalize-kr)의 한국 법령을 Lean 4로 형식화하고, [precedent-kr](https://github.com/legalize-kr/precedent-kr)의 판례로 의미론을 검증한다.

![진행 현황](docs/metrics.svg)

## 동작 방식

1. `legalize-kr`에서 조문 버전을 공포번호·sha256으로 고정한다(`data/statutes/`).
2. 2000~2014년 판례로 문언 규칙(`literal`)을 보정(`calibrated`)한다.
3. 규칙을 동결한 뒤 보정에 쓰지 않은 판례(2015년 이후·2000년 이전)로 판사 재현율을 잰다.

## 빌드

```sh
lake build
```

Lean 4 core만 사용한다(Mathlib 없음).

## 더 보기

- [전체 검증 결과 · 한계 · 집계 기준](docs/results.md)
- [2차 확대(batch2) 차단벽 검증 절차](docs/batch2/protocol.md)
- [판례 사실관계 TSV 전수 검토(2026-12-21)](docs/tsv_review_2026-12-21.md)
- [설계 결정과 남은 과제](docs/handoff.md)
