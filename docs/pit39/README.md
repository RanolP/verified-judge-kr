# 소득세 총수입금액·필요경비 귀속연도 (소득세법 §39): cit40 규칙의 이전(transfer) 시험

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/pit39/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/TimingTransfer/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/PIT/TimingTransfer/Cases/C*.lean` | 판결 하나에 파일 하나(27개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/PIT/TimingTransfer/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/pit39/ledger/<사건번호>.json` | 문장 대장(27건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/pit39/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/pit39/ledger_summary.json` | 집계 |
| `docs/pit39/rules_notes.md` | 규칙 설계 기록 |
| `docs/pit39/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/pit39/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 이전 시험 | 27 | 25/27 | 2 | 1 | 1 | 25 | 5 |

## 이전 구조의 기록

아래는 지운 파일(옛 `TimingTransfer*.lean`, `scripts/pit39/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/TimingTransfer.lean` | 판례 → `VJK.CIT.Timing`(cit40에서 고정한 규칙, 수정 없음) |

추출 프롬프트 `extract_prompt.md`(cit40 프롬프트에서 법령명·용어만 바꿈), 추출 `all_extract.json`,
변환은 cit40과 같은 `scripts/cit40/tsv_from_extract.py`, 생성 `scripts/pit39/gen.sh`.

### 방법

소득세법 제39조는 법인세법 제40조와 같은 권리의무확정주의를 정한다. 새 규칙을 보정하지 않고, cit40에서 고정(f63f842)한 규칙을
참조조문에 소득세법 제39조가 있는 대법원 판결 전부(34건, 2000년 전 9건 포함)에 그대로 적용했다. 모든 판례가 규칙 고정 후 추출이라 전부 검증용이다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 전 기간(이전 시험) | 27 | 25 | 25 |

실패 2건(`scripts/pit39/transfer*_fail.txt`)은 이자소득의 후발적 회수불능(2010두9433, 2013두6718)으로, cit40에서도 규칙에 넣지 못한 후발적 사유 유형이다.
날짜 조건이 없는 규칙이라 시기별 차이는 시험하지 않았다(소득세법 시행령 귀속시기 규정의 버전표는 만들지 않았다).
