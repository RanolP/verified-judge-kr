# verified-judge-kr

[legalize-kr](https://github.com/legalize-kr/legalize-kr)의 한국 법령을 Lean 4로 형식화하고, [precedent-kr](https://github.com/legalize-kr/precedent-kr)의 판례로 의미론을 검증한다.

![진행 현황](docs/metrics.svg)

## 동작 방식

1. `legalize-kr`에서 조문 버전을 공포번호·sha256으로 고정한다(`data/statutes/`).
2. 2000~2014년 판례로 문언 규칙(`literal`)을 보정(`calibrated`)한다.
3. 규칙을 동결한 뒤 보정에 쓰지 않은 판례(2015년 이후·2000년 이전)로 판사 재현율을 잰다.

## 새 구조 이전 (2026-12-25 현재)

판례 theorem을 한 줄 `by decide`에서 "판결문 문장 → 명제 → theorem" 구조로 바꾸고 있다. 61개 영역(cit52 포함) 가운데 57개를 옮겼다.

- 판결문의 모든 문장을 대장(`docs/<영역>/ledger/`)에 두고, 법원이 인정한 사실 구절만 전제(`Findings`)로 옮긴다.
- 원자 사실로 풀지 못한 평가적 판단은 `Assessments`(법원의 판단을 전제로 받음)로 따로 두고 개수를 센다.
- 전역 `axiom`은 없다. 판례마다 가정을 만족하는 모델(`consistent`)을 보이고, `#assert_no_extra_axioms`가 빌드 때 공리를 검사한다.
- 명제는 에이전트가 옮겼고 **사람 검토 전**이다. 수치는 모두 **사후 검증**이다.

| 세트 | 쟁점 | 옛 재현 | 새 구조: 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 |
|---|---:|---:|---:|---:|---:|
| 보정용 | 1,619 | 1,511 | 658 | 344 | 462 |
| 검증용 | 868 | 686 | 327 | 145 | 272 |
| hold-out | 1,549 | 1,269 | 613 | 340 | 349 |
| 1세대1주택 별도 세트 | 94 | 74 | 52 | 22 | 45 |
| 이전(transfer) 시험 | 27 | 25 | 2 | 1 | 1 |
| 합계 | 4,157 | 3,565 | 1,652 | 852 | 1,129 |

증명됨 1,652건 중 575건은 결론의 요건 하나만 증명한 것이다. 미증명은 2,505건이다.

남은 4개 영역(nts14, gift2, defamation, copyright)은 이전 구조다. 위 그림은 새 구조로 옮긴 57개 영역의 수치다. [전체 검증 결과](docs/results.md)의 표는 이전 구조의 수치다. 자세한 내용: [영역별 수치](docs/ledger_progress.md), [cit52](docs/cit52/README.md), [옮기는 규칙](docs/ledger_guide.md).

## 빌드

```sh
lake build
```

Lean 4 core만 사용한다(Mathlib 없음). 새 구조의 판례 파일은 `python3 scripts/ledger/build.py <영역> <사건번호>`로 대장에서 다시 만든다.

## 더 보기

- [전체 검증 결과 · 한계 · 집계 기준](docs/results.md)
- [2차 확대(batch2) 차단벽 검증 절차](docs/batch2/protocol.md)
- [판례 사실관계 TSV 전수 검토(2026-12-21)](docs/tsv_review_2026-12-21.md)
- [설계 결정과 남은 과제](docs/handoff.md)
