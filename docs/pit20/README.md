# 소득 구분: 사업·근로·기타소득 (소득세법 §19~§21, 구 소득세법 §20·§21·§25)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/pit20/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/IncomeClass/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/PIT/IncomeClass/Cases/C*.lean` | 판결 하나에 파일 하나(61개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/PIT/IncomeClass/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/pit20/ledger/<사건번호>.json` | 문장 대장(61건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/pit20/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/pit20/ledger_summary.json` | 집계 |
| `docs/pit20/rules_notes.md` | 규칙 설계 기록 |
| `docs/pit20/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/pit20/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 31 | 29/31 | 16 | 7 | 15 | 15 | 3 |
| 검증용 | 14 | 12/14 | 1 | 0 | 2 | 13 | 0 |
| hold-out | 19 | 15/19 | 4 | 1 | 6 | 15 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `IncomeClass*.lean`, `scripts/pit20/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/IncomeClass.lean` | 규칙(`literal`, `calibrated`; 현재 같음) |
| `VerifiedJudgeKr/PIT/IncomeClassLaws.lean` | 예시(고용관계, 사업성, 열거주의) |
| `VerifiedJudgeKr/PIT/IncomeClassCalibration.lean` | 보정용 판례 |
| `IncomeClassValidation.lean`, `IncomeClassHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/pit20/tsv_from_extract.py`, 생성 `scripts/pit20/gen.sh`.

### 선별

참조조문에 소득세법 제19조·제20조·제21조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 48건,
검증용 2015년 이후 20건, hold-out 2000년 전 93건 중 셋에 하나씩 31건(규칙 고정 후 추출). 1995년 이전 판결의 같은 조문 번호는
다른 내용(구법 제20조 사업, 제21조 근로)이어서 일부만 소득 구분 쟁점이다. 소득 구분 쟁점만 쓴다.

### 규칙

과세관청이 한 소득 구분이 적법한지를 본다.
- 근로소득: 고용관계(또는 유사 계약)에 따른 근로 제공의 대가.
- 사업소득: 영리 목적의 계속·반복성.
- 기타소득: 법이 열거한 항목(열거주의)이고, 근로·사업소득이 아니어야 한다.
- 양도소득: 사업성이 없어야 한다.
- 열거 항목의 시기별 이동(전속계약금 2008년 사업소득, 주식매수선택권 2001·2003년, 직무발명보상금 2017년, 종교인소득 2018년 등;
  `versions.md` §5)은 판결의 열거 해당 판단(`listedOther`)으로 받고 날짜 조건으로 두지 않았다(가정).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 31 | 29 | 29 |
| 검증용(2015~, 규칙 고정 후) | 14 | 12 | 12 |
| hold-out(2000 전, 규칙 고정 후) | 19 | 15 | 15 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 실패는 `scripts/pit20/*_fail.txt`(고정 후 고치지 않음).
hold-out 실패 3건(89누1520, 90누9773, 91누384)은 은행이 금융기관에 지급한 양도성예금증서 이자 등을 이자소득으로 본 처분이
위법하다는 사건이다(받는 쪽의 사업소득). 모형은 이자·배당 구분을 다툼 없는 것으로 두므로 잡지 못한다.

보정용 실패 2건은 금액 산정을 위한 환송이다. 입력이 결론을 거의 정하므로 높은 재현률은 '근로·사업 우선, 기타소득 열거주의'라는
구조가 판결과 모순되지 않음을 보이는 정도다.
