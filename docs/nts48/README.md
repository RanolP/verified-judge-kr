# 가산세 감면: 정당한 사유 (국세기본법 §48①)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/nts48/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/Penalty/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/NTS/Penalty/Cases/C*.lean` | 판결 하나에 파일 하나(55개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/NTS/Penalty/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/nts48/ledger/<사건번호>.json` | 문장 대장(55건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/nts48/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/nts48/ledger_summary.json` | 집계 |
| `docs/nts48/rules_notes.md` | 규칙 설계 기록 |
| `docs/nts48/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/nts48/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 26 | 26/26 | 0 | 0 | 0 | 26 | 1 |
| 검증용 | 15 | 8/15 | 0 | 0 | 0 | 15 | 0 |
| hold-out | 18 | 18/18 | 0 | 0 | 0 | 18 | 2 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Penalty*.lean`, `scripts/nts48/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/Penalty.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/NTS/PenaltyLaws.lean` | 일반 성질(부지·착오만으로 면제 불가, 2007년 이후 두 규칙 일치, calibrated ≤ literal) |
| `VerifiedJudgeKr/NTS/PenaltyCalibration.lean` | 보정용 판례 |
| `PenaltyValidation.lean`, `PenaltyHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/nts48/tsv_from_extract.py`, 생성 `scripts/nts48/gen.sh`.

### 선별

판시사항에 '가산세'와 '정당한 사유'가 함께 나오거나, 참조조문에 국세기본법 제48조를 들고 판시사항에 가산세가 나오는 세무 대법원 판결.
보정용 2000~2014년 27건, 검증용 2015년 이후 12건, hold-out 2000년 전 19건(규칙 고정 후 추출).

### 규칙

- 정당한 사유가 되는 사정: 해석상 견해 대립, 과세관청 공적 견해 신뢰, 의무 이행을 기대할 수 없는 객관적 사정.
- 그것만으로 정당한 사유가 아닌 사정: 법령 부지·착오, 세무대리인 등 제3자의 잘못.
- `literal`: 문언에 '정당한 사유'가 들어온 2007. 1. 1.(법 제8139호) 전 의무에는 적용하지 않는다(그 전 문언은 기한연장 사유만).
- `calibrated`: 시기와 관계없이 정당한 사유 법리 적용.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 26 | 23 | 26 |
| 검증용(2015~, 규칙 고정 후) | 15 | 8 | 8 |
| hold-out(2000 전, 규칙 고정 후) | 18 | 15 | 16 |

검증 실패 7건 중 4건은 제3자 기망(사기적 가공거래, 종업원 횡령)에 속은 납세자다. 보정용에서 '제3자 잘못은 정당한 사유 아님'으로 정한 규칙이
2015년 이후 판례(속은 납세자는 정당한 사유)와 맞지 않았다. hold-out 실패 2건은 공적 견해가 아닌 공무원 안내를 신뢰 범주로 추출한 것.
literal은 2007년 전 문언에 정당한 사유가 없어 hold-out 3건을 놓쳤다.

### 한계

- 입력이 판결의 평가 범주(견해 대립이 '무리가 아닌가', 신뢰 대상이 '공적 견해'인가)라서 결론에 가깝다.
  이 영역의 재현은 사실에서 결론을 계산했다기보다, 판례가 쓰는 범주와 결론의 대응이 일관되는지를 확인한 것이다.
- 2019. 2. 12. 시행령 제28조①(질의회신 신뢰, 법령상 장애)은 범주에 흡수되어 따로 모형화하지 않았다.
