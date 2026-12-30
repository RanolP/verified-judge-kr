# verified-judge-kr

[legalize-kr](https://github.com/legalize-kr/legalize-kr)의 한국 법령을 Lean 4로 형식화하고, [precedent-kr](https://github.com/legalize-kr/precedent-kr)의 판례로 의미론을 검증한다.

![진행 현황](docs/metrics.svg)

## 동작 방식

영역마다 판결문 문장에서 명제를 옮기고, 법원의 결론을 그 명제와 법령 규칙에서 theorem으로 끌어낸다. 자세한 규칙은 [옮기는 규칙](docs/ledger_guide.md).

1. `scripts/ledger/prepare.py`가 판결문(precedent-kr)의 문장을 잘라 대장(`docs/<영역>/ledger/<사건번호>.json`)을 만든다.
2. 영역의 어휘(`World`)와 규칙을 `Rules.lean`과 `docs/<영역>/rules.json`에 쓴다. 조문 원문은 싣지 않고 참조만 둔다.
3. 에이전트가 문장을 분류하고, 쟁점마다 법원이 인정한 사실 구절은 `Findings`, 원자 사실로 풀지 못한 법원의 평가적 판단은 `Assessments`로 옮긴다. 명제마다 문장 번호와 원문 구절을 단다. 다른 에이전트가 검토한다.
4. `scripts/ledger/build.py`가 대장을 검사하고(구절이 그 문장의 부분 문자열인지, 인정사실에 평가·규칙 술어가 없는지 등. 원문 저장소가 있으면 문장도 다시 대조) 판결마다 Lean 파일을 만든다.
5. 끌어낼 수 있으면 `holding` theorem을 두고, 아니면 미증명으로 남기고 종류와 이유를 적는다.
6. `scripts/ledger/summary.py`가 영역별로 집계하고, `lake build`가 증명을 확인한다.

증명 가운데에는 `Assessments`, 곧 법원의 판단을 전제로 받아야 성립하는 것이 있다. 아래 표의 "증명됨"은 이것을 포함한 수이고, 판단 전제 없이 증명한 수를 따로 적는다. 판단 전제를 쓴 증명을 어떻게 셀지는 아직 사람이 정하지 않았다.

## 새 구조 이전 (2026-12-25 현재)

판례 theorem을 한 줄 `by decide`에서 "판결문 문장 → 명제 → theorem" 구조로 바꿨다. <!-- stats:areas -->87<!-- /stats:areas -->개 영역(cit52 포함) 전부를 옮겼다.

- 판결문의 모든 문장을 대장(`docs/<영역>/ledger/`)에 두고, 법원이 인정한 사실 구절만 전제(`Findings`)로 옮긴다.
- 원자 사실로 풀지 못한 평가적 판단은 `Assessments`(법원의 판단을 전제로 받음)로 따로 두고 개수를 센다.
- 전역 `axiom`은 없다. 판례마다 가정을 만족하는 모델(`consistent`)을 보이고, `#assert_no_extra_axioms`가 빌드 때 공리를 검사한다.
- 명제는 에이전트가 옮겼고 **사람 검토 전**이다. 수치는 모두 **사후 검증**이다.

<!-- stats:table -->
| 세트 | 쟁점 | 옛 재현 | 새 구조: 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 |
|---|---:|---:|---:|---:|---:|
| 보정용 | 3,009 | 1,775 | 1,071 | 638 | 635 |
| 검증용 | 2,075 | 909 | 537 | 304 | 364 |
| hold-out | 2,061 | 1,317 | 718 | 401 | 413 |
| 1세대1주택 별도 세트 | 94 | 74 | 51 | 22 | 43 |
| 이전(transfer) 시험 | 27 | 25 | 4 | 1 | 3 |
| 합계 | 7,266 | 4,100 | 2,381 | 1,366 | 1,458 |
<!-- /stats:table -->

<!-- stats:note -->
증명됨 2,381건 중 783건은 결론보다 약한 목표다(요건 일부만 증명했거나, 막는 사유가 없다는 것까지는 증명하지 않음). 미증명은 4,885건이다.
<!-- /stats:note -->

위 그림은 <!-- stats:areas -->87<!-- /stats:areas -->개 영역의 수치다. [전체 검증 결과](docs/results.md)의 표는 이전 구조의 수치다. 자세한 내용: [영역별 수치](docs/ledger_progress.md), [cit52](docs/cit52/README.md), [옮기는 규칙](docs/ledger_guide.md).

## 빌드

```sh
lake build
```

Lean 4 core만 사용한다(Mathlib 없음). 새 구조의 판례 파일은 `python3 scripts/ledger/build.py <영역> <사건번호>`로 대장에서 다시 만든다.

clone 뒤 `git config core.hooksPath .githooks`를 한 번 실행한다. 그러면 대장을 커밋할 때 집계·`docs/metrics.svg`·이 README의 수치를 다시 계산해 같은 커밋에 넣는다. 손으로 만들 때는 `python3 scripts/update_stats.py`를 쓴다(충돌 없는 `cherry-pick`과 `rebase`(`--continue` 포함)는 커밋을 고치지 못해, 수가 어긋나면 돌리라고 알리기만 한다). 수치가 바뀌는 `git merge`는 한 번 멈춘다. `git commit`으로 마친다.

## 더 보기

- [전체 검증 결과 · 한계 · 집계 기준](docs/results.md)
- [2차 확대(batch2) 차단벽 검증 절차](docs/batch2/protocol.md)
- [판례 사실관계 TSV 전수 검토(2026-12-21)](docs/tsv_review_2026-12-21.md)
- [설계 결정과 남은 과제](docs/handoff.md)
