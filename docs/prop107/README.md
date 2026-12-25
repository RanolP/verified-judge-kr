# 재산세 납세의무자 형식화 (구 지방세법 제182조·제183조·제234조의9, 지방세법 제107조)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/prop107/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/LocalTax/PropertyTaxpayer/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/LocalTax/PropertyTaxpayer/Cases/C*.lean` | 판결 하나에 파일 하나(29개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/LocalTax/PropertyTaxpayer/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/prop107/ledger/<사건번호>.json` | 문장 대장(29건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/prop107/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/prop107/ledger_summary.json` | 집계 |
| `docs/prop107/rules_notes.md` | 규칙 설계 기록 |
| `docs/prop107/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/prop107/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 11 | 10/11 | 5 | 5 | 0 | 6 | 1 |
| 검증용 | 9 | 9/9 | 2 | 1 | 1 | 7 | 1 |
| hold-out | 13 | 12/13 | 6 | 5 | 1 | 7 | 2 |

## 이전 구조의 기록

아래는 지운 파일(옛 `PropertyTaxpayer*.lean`, `scripts/prop107/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

Lean 코드는 `VerifiedJudgeKr/LocalTax/`에 있다.

| 파일 | 내용 |
|---|---|
| `PropertyTaxpayer.lean` | 사실상 소유자 원칙, 공부상 소유자·주된 상속자·사용자, 신탁재산 시기별 특칙, `literal`·`calibrated` |
| `PropertyTaxpayerLaws.lean` | 일반 성질 theorem(신탁 시기별 납세의무자) |
| `PropertyTaxpayerCalibration.lean` | 보정용 판례 (`scripts/prop107/calibration.tsv`, `scripts/prop107/gen.sh`) |
| `PropertyTaxpayerValidation.lean`, `PropertyTaxpayerHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

### 판례 집합

참조조문에 지방세법 제107조 또는 구 제183조를 든 세무 대법원 판결 57건. 보정용 2000~2014년 27건, 검증용 2015년 이후 8건,
hold-out 2000년 전 22건. 과세대상·세율·감면만 다룬 쟁점은 넣지 않는다. 보정용 납세의무자 쟁점은 14개, 그중 11개를 입력했다.
추출 지침 `extract_prompt.md`, 원자료 `calibration_extract.json`. 변환은 `scripts/prop107/tsv_from_extract.py`(기계 변환).

### 조문 버전

`versions.md` 참조. 신탁재산 납세의무자(과세기준일 기준): 1994년 전 특칙 없음, 1994. 5. 1.~2013년 위탁자(제4611호),
2014~2020년 수탁자(제12153호), 2021년부터 위탁자(제17769호). 사실상 소유자 원칙은 종합토지세 1990년, 재산세 2005년부터이고
그 전 건물 재산세는 과세대장 등재자 원칙(권리 변동 시 사실상 소유자)이다. 모형은 두 원칙을 '사실상 소유자 판단 우선, 없으면 공부상 소유자'로 합친다.

### 규칙

| | `literal` | `calibrated` |
|---|---|---|
| 신탁재산 | 시기별 특칙 주체(위탁자 또는 수탁자)만 | 위탁자 특칙은 신탁등기된 재산만: 위탁자 특칙 시기의 수탁자는 일반 원칙(2004두8767) |
| 일반 | 사실상 소유자 판단 우선. 상속 미등기·미신고는 주된 상속자, 귀속 불분명은 사용자, 공부상 소유자 의제, 대금 미지급 매수인 아님 | 같음 |

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 11 | 8 | 10 |
| 검증용(2015~, 규칙 고정 b15eced 후) | 9 | 7 | 7 |
| hold-out(규칙 고정 후 추출) | 13 | 11 | 11 |

hold-out은 2000년 전 구 제182조·제234조의9 판결 14건과, 보정 선별(제107조·제183조)에서 빠졌던 2000~2014년 구 조문 번호 판결 16건이다
(2000년 전 '제107조'는 취득세 비과세 조문이라 납세의무자 쟁점이 없었다). 실패 2건은 공부상 소유자가 아니라는 입력만 있는 쟁점.

검증 실패 2건은 2013년분 지역주택조합 신탁재산(조합이 납세의무자, 2013년 한 해의 단서). 모형에 주택조합 지위 입력이 없다.

### 한계

- 신탁등기 여부를 입력으로 받지 않는다(추출 필드 없음). 보정 규칙은 그 대신 수탁자에게 일반 원칙을 적용한다.
- 체비지·보류지 사업시행자, 종중, 연부매수, 주택 건물·부속토지 안분 같은 특칙 쟁점은 사실 필드가 없어 건너뛴다.
