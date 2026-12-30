# 보증 방식·보증인 보호 (guar428)

민법 제428조의2·제428조의3·제430조·제436조의2와 보증인 보호를 위한 특별법을 옮기고, 판결 39건의 쟁점 47개를 대장으로 만들었다.
소멸시효 일반, 어음보증, 외국법이 준거법인 보증, 독립적 은행보증은 다루지 않는다. 옮기는 규칙은 `docs/ledger_guide.md`와 `annotate.md`.

**규칙과 명제는 에이전트가 썼고 사람 검토 전이다.** 옛 구조가 없던 새 영역이어서 `old_results.json`이 없다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Civil/Guarantee/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/Civil/Guarantee/Checks.lean` | 시행일·기간 경계와 반례 |
| `VerifiedJudgeKr/Civil/Guarantee/Cases/` | 판결 하나에 파일 하나. `scripts/ledger/build.py`가 만든다 |
| `ledger/`, `lower_courts.json` | 문장 대장과 원심 연결 |
| `rules.json`, `versions.md`, `rules_notes.md`, `ledger_gaps.txt` | 허용 목표와 법리, 시행일, 설계·검토 기록, 공백 |

## 결과 (사후 검증)

| 세트 | 쟁점 | 증명됨 | 그중 약한 목표 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용(규칙의 법리를 뽑은 대법원 판결) | 11 | 3 | 2 | 1 | 3 | 8 | 4 |
| 검증용(제430조 대법원 판결) | 19 | 3 | 1 | 3 | 0 | 16 | 3 |
| hold-out(하급심) | 17 | 3 | 2 | 3 | 0 | 14 | 6 |
| 합계 | 47 | 9 | 5 | 7 | 3 | 38 | 13 |

미증명 38개 가운데 15개는 다툰 점의 답이 평가 술어 하나여서 그것을 받으면 순환이 되는 것이다.

| 증명된 쟁점 | 목표 | | 판단 전제 | 이 판결 자신의 법리 |
|---|---|---|---:|---|
| 2003가합14244-1 | `¬ CutReaches w` |  | 0 |  |
| 2004다46601-1 | `CutReaches w` | 약한 목표 | 0 | workout_not_exception |
| 2005가단4779-1 | `Reduced w` | 약한 목표 | 0 |  |
| 2013가합72829-1 | `w.renewed = false → ¬ SpecialRegime w` | 약한 목표 | 0 |  |
| 2013다23372-2 | `Article4Met w` | 약한 목표 | 1 | principal_is_cap |
| 2018다282473-1 | `¬ FormVoid w` |  | 2 | seal_by_agent |
| 2018다42231-1 | `PresumedPeriodNoBar w` | 약한 목표 | 0 | period_is_accrual |
| 2019다216299-1 | `¬ CutReaches w` |  | 0 |  |
| 2019다226135-1 | `¬ CutReaches w` |  | 0 | no_analogy_regional_fund |
