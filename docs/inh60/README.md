# 상속·증여재산 평가: 시가와 보충적 평가방법 (상증세법 §60~§63, 구 상속세법 §9)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/inh60/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Gift/Valuation/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/Gift/Valuation/Cases/C*.lean` | 판결 하나에 파일 하나(134개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/Gift/Valuation/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/inh60/ledger/<사건번호>.json` | 문장 대장(134건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/inh60/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/inh60/ledger_summary.json` | 집계 |
| `docs/inh60/rules_notes.md` | 규칙 설계 기록 |
| `docs/inh60/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 84 | 74/84 | 18 | 1 | 25 | 66 | 22 |
| 검증용 | 33 | 26/33 | 13 | 0 | 17 | 20 | 8 |
| hold-out | 55 | 48/55 | 11 | 0 | 13 | 44 | 10 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Valuation*.lean`, `scripts/inh60/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Gift/Valuation.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Gift/ValuationLaws.lean` | 예시(시가 있으면 보충적 평가 위법, 비정상 거래, 평가기간 밖 가액) |
| `VerifiedJudgeKr/Gift/ValuationCalibration.lean` | 보정용 판례 |
| `ValuationValidation.lean`, `ValuationHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/inh60/tsv_from_extract.py`, 생성 `scripts/inh60/gen.sh`.

### 선별

참조조문에 상속세 및 증여세법 제60조·제61조 또는 구 상속세법 제9조가 있는 세무 대법원 판결(사건번호 중복 제거).
보정용 2000~2014년 73건, 검증용 2015년 이후 35건, hold-out 2000년 전 판결을 하나 걸러 뽑은 59건(규칙 고정 후 추출).
평가 방법의 적법 여부 쟁점만 쓴다. 양도소득세·법인세 등에서 상증세법 평가 규정을 준용한 사건도 포함한다.

### 규칙

- 과세관청이 보충적 방법으로 평가: 시가로 볼 가액이 없고(`marketExists` false), 보충적 방법을 법령대로 적용했으면 적법.
- 과세관청이 매매·감정·수용·경매가액으로 평가: 그 가액이 시가여야 한다. 일반적·정상적 거래, 유사재산이면 동일·유사해야 한다.
- `literal`: 시행령 제49조가 평가기간 안 가액'에 한하여' 시가로 본 1999. 1. 1.~2004. 12. 31.에는 평가기간 밖 가액을 시가로 쓸 수 없다.
  1997~1998년은 '포함한다'(예시)였고, 2005년부터는 평가기간 밖 가액도 평가심의위원회 자문으로 시가에 넣을 수 있다.
- `calibrated`: 시행령의 시가 유형은 예시라는 판례(2013두13723 등)에 따라 평가기간을 요건으로 보지 않는다.
- 구 상속세법(1996년 이전) 원문은 legalize-kr에 없다. 1997년 전 평가기준일에도 같은 시가 원칙을 쓴다(가정).
- 보충적 방법의 산식(순손익·순자산 가중치, 최대주주 할증, 80% 하한 등)은 판결의 판단(`supplementaryOk`)으로 받는다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 84 | 72 | 72 |
| 검증용(2015~, 규칙 고정 후) | 33 | 25 | 25 |
| hold-out(2000 전, 규칙 고정 후) | 55 | 43 | 43 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 실패는 `scripts/inh60/*_fail.txt`(고정 후 고치지 않음).
검증용·hold-out 모두 `literal`과 `calibrated`가 같은 결과를 냈다. 1999~2004년 닫힌 목록 시기에 평가기간 밖 가액이 문제된 사건이 없었다.

실패 유형:
- 근저당 채권최고액·임대료 환산 평가(구법 특례): 시가가 있으면 그 특례를 쓸 수 없다는 판례(91누2137, 97누8366, 89누6457, 90누1106).
  모형은 '기타 방법'에서 시가 존재를 적법 요건으로 보지 않는다.
- 법원 감정가액이 시가로 인정되어 과세관청 감정가액을 넘는 부분이 취소된 사건(2024두54348, 2024두61780).
- 심리미진 환송(`undetermined`) 다수.

보정용 실패 12건 중 7건은 심리미진 환송(`undetermined`)이고, 나머지는 근저당 감정가액을 보충적 방법으로 본 사안(97누1679),
위법하나 정당세액 범위 내라 적법(2005두13148) 등 추출 필드로 구분되지 않는 사안이다(`scripts/inh60/calibration_fail.txt`).
