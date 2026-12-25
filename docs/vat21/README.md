# 부가가치세 영세율 (구 부가가치세법 §11, 부가가치세법 §21~§25)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/vat21/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/VAT/ZeroRate/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/VAT/ZeroRate/Cases/C*.lean` | 판결 하나에 파일 하나(27개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/VAT/ZeroRate/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/vat21/ledger/<사건번호>.json` | 문장 대장(27건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/vat21/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/vat21/ledger_summary.json` | 집계 |
| `docs/vat21/rules_notes.md` | 규칙 설계 기록 |
| `docs/vat21/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/vat21/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 9 | 7/9 | 4 | 2 | 2 | 5 | 0 |
| 검증용 | 4 | 4/4 | 1 | 1 | 0 | 3 | 0 |
| hold-out | 14 | 14/14 | 8 | 8 | 0 | 6 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `ZeroRate*.lean`, `scripts/vat21/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/VAT/ZeroRate.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/VAT/ZeroRateLaws.lean` | 예시(국외 반출, 첨부서류, 외화 수령, 2002년 업종 열거) |
| `VerifiedJudgeKr/VAT/ZeroRateCalibration.lean` | 보정용 판례 |
| `ZeroRateValidation.lean`, `ZeroRateHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/vat21/tsv_from_extract.py`, 생성 `scripts/vat21/gen.sh`.

### 선별

참조조문에 (구) 부가가치세법 제11조 또는 제21조~제25조가 있는 세무 대법원 판결. 보정용 2000~2014년 14건, 검증용 2015년 이후 7건,
hold-out 2000년 전 17건(규칙 고정 후 추출). 영세율 적용 여부 쟁점만 쓴다.

### 규칙

- 수출 재화: 국외 반출(내국신용장·구매확인서 포함).
- 국외 제공 용역: 국외 제공.
- 선박·항공기 외국항행 용역: 그 자체로 영세율.
- 외화 획득(국내에서 비거주자·외국법인에 공급): 비거주자 등 공급, 외화(외국환은행) 수령, 2002. 1. 1.부터 시행령 열거 업종.
- 조특법 등 특례: 영세율.
- `literal`: 시행령 첨부서류 제출을 요건으로 읽는다.
- `calibrated`: 첨부서류는 협력의무이고 요건이 아니다(2004두8224).
- 상호주의(1978년 비거주자 공급자, 2000. 7.~2001. 12. 및 2016. 7. 이후 공급받는 자의 나라), 표준산업분류, 내국신용장 개설 기한은 모형 밖이다.
  '국내사업장과 관련 없이' 요건은 판례에서 나온 것이라 `foreignRecipient` 판단으로 받는다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 9 | 6 | 7 |
| 검증용(2015~, 규칙 고정 후) | 4 | 4 | 4 |
| hold-out(2000 전, 규칙 고정 후) | 14 | 14 | 14 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 영세율 쟁점이 아닌 쟁점(공급시기, 매입세액, 다음 과세기간 공제)은 건너뛰었다.
hold-out은 1980년대 외화 획득(국내 비거주자 공급) 사건이 대부분이다. 1983년 이후 원화 수령 요건이 있어 외화 수령이 안 된 83누409는 영세율 배제로 맞았다.
표본이 작고(검증 4, hold-out 14) 쟁점이 단순해 높은 재현률이 규칙의 정확성을 강하게 보여 주지는 않는다.

보정용 실패: 2007두19294(신의칙으로 영세율 인정), 99두9247(임가공 원자재 반출은 공급 아님).
