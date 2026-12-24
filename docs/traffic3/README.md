# 교통사고처리 특례: 반의사불벌·보험 특례와 배제 사유 (교통사고처리 특례법 §3②·§4)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/traffic3/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Crim/TrafficAccident/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/Crim/TrafficAccident/Cases/C*.lean` | 판결 하나에 파일 하나(60개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/Crim/TrafficAccident/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/traffic3/ledger/<사건번호>.json` | 문장 대장(60건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/traffic3/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/traffic3/ledger_summary.json` | 집계 |
| `docs/traffic3/rules_notes.md` | 규칙 설계 기록 |
| `docs/traffic3/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 22 | 21/22 | 15 | 6 | 17 | 7 | 4 |
| 검증용 | 19 | 17/19 | 12 | 4 | 12 | 7 | 4 |
| hold-out | 24 | 22/24 | 11 | 1 | 11 | 13 | 5 |

## 이전 구조의 기록

아래는 지운 파일(옛 `TrafficAccident*.lean`, `scripts/traffic3/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Crim/TrafficAccident.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Crim/TrafficAccidentLaws.lean` | 예시(단서 사유 시행일, 중상해 2009/2010) |
| `VerifiedJudgeKr/Crim/TrafficAccidentCalibration.lean` | 보정용 판례 |
| `TrafficAccidentValidation.lean`, `TrafficAccidentHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/traffic3/tsv_from_extract.py`, 생성 `scripts/traffic3/gen.sh`.
음주운전 자체는 `docs/dui44`가 다룬다.

### 선별

참조조문에 교통사고처리 특례법 제3조·제4조가 있는 형사 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 29건,
검증용 2015년 이후 21건, hold-out 2000년 전 131건 중 45건 무작위(seed 4) 추출(규칙 고정 후).

### 규칙

`lawful` = 공소 제기 가능. 특례 배제(사망 ∨ 도주 ∨ 단서 각 호 해당) ∨ (처벌불원 없음 ∧ (보험 미가입 ∨ 중상해)).
- 단서 각 호 시행일(사고일 기준): 1~8호 1982, 보도침범·승객추락 1993. 7. 1., 어린이보호구역 2009. 12. 22., 화물 낙하 2017. 12. 3.
- 중상해의 보험 특례 배제: `literal`은 법률 문언(제9941호, 2010. 1. 25.), `calibrated`는 헌재 2009. 2. 26. 2005헌마764 위헌결정일
  (헌재 결정은 legalize-kr에 없어 일반 지식으로 넣었다. 검증 필요).
- 보험 가입이 적혀 있지 않으면 가입으로 본다. `calibrated`는 처벌불원이 쟁점인데 보험이 적혀 있지 않으면 미가입으로 본다(2012도568).
- 단서 사유의 요건 충족(중앙선 침범의 부득이성, 직접 원인 등)은 판결의 판단(`exceptionMet`)으로 입력받는다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 22 | 20 | 21 |
| 검증용(2015~, 규칙 고정 후) | 19 | 17 | 17 |
| hold-out(2000 전, 규칙 고정 후) | 24 | 20 | 22 |

실패는 `scripts/traffic3/*_fail.txt`(고정 후 고치지 않음). 중앙선 침범 여부 심리미진 환송(2003도8145) 1건.

검증용 21건·hold-out 45건 중 특례 적용과 무관한 쟁점(과실 유무, 인과관계, 증거능력 등)은 `kind other`로 빠졌다(검증용 19, hold-out 24 쟁점).

#### 규칙 고정 후 실패 분석 (고치지 않음)

- **운전자 아닌 피고인**(2016도21034-2): 트럭 상하차 작업팀장은 운전자가 아니어서 특례법이 아니라 형법 제268조가 적용된다. 규칙은 '운전자' 요건을 입력으로 받지 않는다.
- **긴급자동차 신호위반**(2017도12194): 도로교통법 제29조 제2항은 신호 준수 의무를 면제하지 않는다는 법리로 환송. 추출이 예외 해당 여부를 결론과 다르게 적었다.
- **보험 증명의 범위**(84도2194): 사업용 차량 공제 약관이 '확정판결 배상금 전액 보상'인지가 쟁점. `insured` 입력 하나로는 증명서면의 요건을 담지 못한다.
- **공소장 기재 범위**(91도2674-2): 공소장에 든 단서 호만 판단할 수 있다는 절차 법리. 규칙 범위 밖.
- `literal`은 추가로 처벌불원 의사표시의 효력(제3자 표시·조건부 표시, 83도1052, 84도473)을 못 맞혔다. 보정의 '합의 정보가 있으면 보험 기본값을 바꾼다' 조정이 hold-out에서 2건 더 맞혔다.
