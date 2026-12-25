# 금품 청산 (wage36)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/wage36/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Labor/WageSettlement/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/Labor/WageSettlement/Cases/C*.lean` | 판결 하나에 파일 하나(64개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/Labor/WageSettlement/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/wage36/ledger/<사건번호>.json` | 문장 대장(64건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/wage36/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/wage36/ledger_summary.json` | 집계 |
| `docs/wage36/rules_notes.md` | 규칙 설계 기록 |
| `docs/wage36/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 35 | 29/35 | 17 | 4 | 19 | 18 | 8 |
| 검증용 | 28 | 25/28 | 11 | 1 | 16 | 17 | 2 |
| hold-out | 18 | 17/18 | 8 | 4 | 5 | 10 | 2 |

## 이전 구조의 기록

아래는 지운 파일(옛 `WageSettlement*.lean`, `scripts/wage36/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

근로기준법 제36조(퇴직·사망 시 14일 이내 금품 청산), 구 근로기준법(1953년법) 제30조, 근로자퇴직급여 보장법 제9조, 반의사불벌 조항을 Lean 4로 옮기고 대법원 형사 판결로 검증한다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Labor/WageSettlement.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Labor/WageSettlementLaws.lean` | 조문 단위 성질(예시) |
| `VerifiedJudgeKr/Labor/WageSettlementCalibration.lean` | 보정용 판례 |
| `WageSettlementValidation.lean`, `WageSettlementHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`,
변환 `scripts/wage36/tsv_from_extract.py`, 생성 `scripts/wage36/gen.sh`.

### 선별

참조조문에 근로기준법 제36조(1997. 3. 13. 이후 선고)·구 근로기준법 제30조(그 전 선고)·근로자퇴직급여 보장법 제9조가 있는 형사 대법원 판결(사건번호 중복 제거).
보정용 2000~2014년 31건, 검증용 2015년 이후 20건, hold-out 2000년 전 14건 전부(규칙 고정 후 추출).

### 규칙

`lawful` = 죄 성립·처벌 가능. 근로자 ∧ 사용자 ∧ 퇴직·사망 ∧ 14일 내 미지급 ∧ ¬합의 연장 ∧ (1980. 12. 31. 전이면 청산 요구) ∧ ¬(반의사불벌 기간 중 처벌불원).
- 반의사불벌: 근로기준법 2005. 7. 1.~2026. 10. 8. 전, 퇴직급여법 2012. 7. 26.부터(지급사유 발생일 기준).
- `calibrated`: 지급의무의 존부·범위를 다툴 만한 근거가 있으면 고의 부정, 모든 성의를 다해도 지급할 수 없었던 불가피한 사정이면 책임조각(판례).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 35 | 21 | 29 |
| 검증용(2015~, 규칙 고정 후) | 28 | 22 | 25 |
| hold-out(2000 전, 규칙 고정 후) | 18 | 16 | 17 |

보정용 실패 6건 중 5건은 사용자성·불가피한 사정 심리미진 환송(기대 undetermined)이고, 1건(2005도4462)은 추출이 불가피한 사정을 적지 않았다.

#### 규칙 고정 후 실패 분석 (고치지 않음)

- **연장 합의 뒤 약정기일 미지급**(2023도188): 합의로 연장한 기일까지도 지급하지 않으면 죄가 성립한다는 사안. 규칙은 '연장 합의'만 보고 불성립으로 판단했다. 연장 기일 도과 여부 입력이 필요하다.
- **근로자성·사업장 규모 심리미진 환송**(2023도5476, 2024도14708, 기대 undetermined)과 **불가피한 사정 심리미진**(94도1477-3).
- `literal`은 추가로 불가피한 사정에 의한 책임조각(2014도12753, 92도2089)과 지급의무 존부 다툼(2022도742)을 못 맞혔다. 판례 보정 두 요소가 검증·hold-out에서 모두 유효했다.
