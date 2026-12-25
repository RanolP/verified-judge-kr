# 양도소득 과세대상 자산 (소득세법 §94, 구 §23)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/pit94/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/CapitalAsset/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/PIT/CapitalAsset/Cases/C*.lean` | 판결 하나에 파일 하나(16개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/PIT/CapitalAsset/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/pit94/ledger/<사건번호>.json` | 문장 대장(16건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/pit94/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/pit94/ledger_summary.json` | 집계 |
| `docs/pit94/rules_notes.md` | 규칙 설계 기록 |
| `docs/pit94/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/pit94/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 15 | 14/15 | 3 | 1 | 2 | 12 | 5 |
| 검증용 | 2 | 2/2 | 1 | 0 | 1 | 1 | 0 |
| hold-out | 1 | 1/1 | 0 | 0 | 0 | 1 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `CapitalAsset*.lean`, `scripts/pit94/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/CapitalAsset.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/PIT/CapitalAssetLaws.lean` | 예시(자산 종류별 과세 시작일, 상장주식) |
| `VerifiedJudgeKr/PIT/CapitalAssetCalibration.lean` | 보정용 판례 |
| `CapitalAssetValidation.lean`, `CapitalAssetHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/pit94/tsv_from_extract.py`, 생성 `scripts/pit94/gen.sh`.
'양도' 해당 여부는 `docs/pit88`, 양도가액 산정은 `docs/pit96`이 다룬다.

### 선별

참조조문에 소득세법 제94조·구 제23조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 53건(과세대상 자산 쟁점 15건),
검증용 2015년 이후 12건, hold-out 2000년 전 427건 중 45건 무작위(seed 94) 추출(규칙 고정 후).

### 규칙

양도소득세 적법 = 열거 자산 ∧ 그 자산의 과세 기간·요건 ∧ 사업소득 아님. 날짜 조건은 버전표에서 옮겼다(양도일 기준):
토지·건물 1975~, 부동산에 관한 권리 1979~(임차권은 등기), 기타자산 1979~(시행령 요건), 비상장주식 1991~,
상장주식 1999~2000 대주주, 2001~ 대주주 ∨ 장외 양도, 파생상품 2016~, 열거 밖 자산은 과세하지 않음.
- `calibrated`: 상장주식 대주주 여부를 판결이 확정하지 않으면 판단 유보.
- 대주주 지분율·시가총액 기준(시행령 제157조, 46개 버전)과 기타자산 비율 요건은 판결의 판단(`major`, `requirements`)으로 입력받는다(가정).
- 신탁 수익권(2021~), 이축권(2020~), 해외주식(2020~)은 별도 자산 종류로 두지 않았다(표본 없음).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 15 | 13 | 14 |
| 검증용(2015~, 규칙 고정 후) | 2 | 2 | 2 |
| hold-out(2000 전, 규칙 고정 후) | 1 | 1 | 1 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`.

실패는 `scripts/pit94/*_fail.txt`(고정 후 고치지 않음). 해외 예탁기관 명의 주식(DR, 2011두18557)은 모형 밖이다. 보정용 표본이 15건으로 작다.

고정 후 평가: 검증용 12건·hold-out 45건을 추출했지만 과세대상 자산 쟁점은 각각 2건·1건뿐이었다(나머지는 양도차익 산정, 양도 해당 여부,
장기보유특별공제 등). 전부 맞혔으나 표본이 너무 작아 검증 근거로는 약하다. 날짜 조건(자산 종류별 과세 시작일)을 실제로 가르는 사례는 없었다.
