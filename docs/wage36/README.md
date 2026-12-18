# 금품 청산 (wage36)

근로기준법 제36조(퇴직·사망 시 14일 이내 금품 청산), 구 근로기준법(1953년법) 제30조, 근로자퇴직급여 보장법 제9조, 반의사불벌 조항을 Lean 4로 옮기고 대법원 형사 판결로 검증한다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Labor/WageSettlement.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Labor/WageSettlementLaws.lean` | 조문 단위 성질(예시) |
| `VerifiedJudgeKr/Labor/WageSettlementCalibration.lean` | 보정용 판례 |
| `WageSettlementValidation.lean`, `WageSettlementHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`,
변환 `scripts/wage36/tsv_from_extract.py`, 생성 `scripts/wage36/gen.sh`.

## 선별

참조조문에 근로기준법 제36조(1997. 3. 13. 이후 선고)·구 근로기준법 제30조(그 전 선고)·근로자퇴직급여 보장법 제9조가 있는 형사 대법원 판결(사건번호 중복 제거).
보정용 2000~2014년 31건, 검증용 2015년 이후 20건, hold-out 2000년 전 14건 전부(규칙 고정 후 추출).

## 규칙

`lawful` = 죄 성립·처벌 가능. 근로자 ∧ 사용자 ∧ 퇴직·사망 ∧ 14일 내 미지급 ∧ ¬합의 연장 ∧ (1980. 12. 31. 전이면 청산 요구) ∧ ¬(반의사불벌 기간 중 처벌불원).
- 반의사불벌: 근로기준법 2005. 7. 1.~2026. 10. 8. 전, 퇴직급여법 2012. 7. 26.부터(지급사유 발생일 기준).
- `calibrated`: 지급의무의 존부·범위를 다툴 만한 근거가 있으면 고의 부정, 모든 성의를 다해도 지급할 수 없었던 불가피한 사정이면 책임조각(판례).

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 35 | 21 | 29 |

보정용 실패 6건 중 5건은 사용자성·불가피한 사정 심리미진 환송(기대 undetermined)이고, 1건(2005도4462)은 추출이 불가피한 사정을 적지 않았다.
