# 자경농지 양도소득세 비과세·감면 (구 소득세법 §5(6)라, 조세특례제한법 §69)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/farm69/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Farm/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/PIT/Farm/Cases/C*.lean` | 판결 하나에 파일 하나(32개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/PIT/Farm/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/farm69/ledger/<사건번호>.json` | 문장 대장(32건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/farm69/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/farm69/ledger_summary.json` | 집계 |
| `docs/farm69/rules_notes.md` | 규칙 설계 기록 |
| `docs/farm69/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 7 | 7/7 | 0 | 0 | 0 | 7 | 3 |
| 검증용 | 2 | 2/2 | 1 | 0 | 1 | 1 | 0 |
| hold-out | 25 | 23/25 | 18 | 13 | 6 | 7 | 4 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Farm*.lean`, `scripts/farm69/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Farm.lean` | 규칙(`literal`, `calibrated`; 현재 같음) |
| `VerifiedJudgeKr/PIT/FarmLaws.lean` | 예시(8년 문턱, 1991년 재촌 요건, 직접 경작) |
| `VerifiedJudgeKr/PIT/FarmCalibration.lean` | 보정용 판례 |
| `FarmValidation.lean`, `FarmHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/farm69/tsv_from_extract.py`, 생성 `scripts/farm69/gen.sh`.

### 선별

판시사항에 '자경', '직접 경작', '8년 이상'이 나오는 세무 대법원 판결. 보정용 2000~2014년 11건, 검증용 2015년 이후 3건,
hold-out 2000년 전 35건(규칙 고정 후 추출).

### 규칙

- 8년 이상 경작(통산), 직접 경작, 양도일 현재 농지.
- 재촌: 1991. 1. 1. 양도분부터.
- 주거·상업·공업지역 편입·환지예정지 배제: 1989. 1. 1.부터.
- 1994~1998년(구 조세감면규제법)은 원문이 legalize-kr에 없어 1991~1993년 규칙을 이어 쓴다(가정).
- 재촌 거리(20km·30km), 소득 3,700만원 기준, 3년 특례, 상속 통산은 모형 밖(판결의 판단을 불리언 입력으로 받음).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 7 | 4 | 4 |
| 검증용(2015~, 규칙 고정 후) | 2 | 2 | 2 |
| hold-out(2000 전, 규칙 고정 후) | 25 | 23 | 23 |

hold-out은 1975~1993년 구 소득세법 비과세 사건이다. 재촌 요건 1991년 시행, 편입 배제 1989년 시행을 버전표에서 옮긴 문언 규칙이
23/25를 맞혔다. 실패는 대토(8년 요건 없는 제도) 1건, 환송 1건.

### 한계

- 보정 표본이 7건이고 그중 3건은 사실 필드가 비어 있다. 이 영역은 규칙을 보정했다기보다 버전표에서 옮긴 문언 규칙을 검증하는 데 가깝다.
