# 법인세 손금 (법인세법 §19, 구 법인세법 §9, 손금불산입 규정)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Deduction.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/CIT/DeductionLaws.lean` | 예시(사업관련성, 실제 지출, 손금불산입, 위법 지출, 통상성 시행) |
| `VerifiedJudgeKr/CIT/DeductionCalibration.lean` | 보정용 판례 |
| `DeductionValidation.lean`, `DeductionHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/cit19/tsv_from_extract.py`, 생성 `scripts/cit19/gen.sh`.

## 선별

참조조문에 법인세법 제19조 또는 구 법인세법 제9조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 50건,
검증용 2015년 이후 11건, hold-out 2000년 전 82건 중 50건(고르게 뽑음, 규칙 고정 후 추출). 손금 산입 여부 쟁점만 쓴다.

## 규칙

손금 = 사업 관련 ∧ 통상성 ∧ 실제 지출(손실 확정) ∧ 손금불산입 규정 비해당 ∧ 사회질서에 심히 반하지 않음.
- `literal`: 통상성('일반적으로 인정되는 통상적인 것이거나 수익과 직접 관련된 것')은 1999. 1. 1. 이후 개시 사업연도부터 요건.
  그 전 구 법인세법 제9조는 순자산 감소만 요구했다.
- `calibrated`: 통상성을 늘 요건으로 본다.
- 개별 손금불산입 규정(접대비 한도·증빙 기준, 임원 보수, 업무무관, 지급이자 등, `versions.md`)은 판결의 판단(`disallowed`)으로 받는다.

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 43 | 41 | 41 |
| 검증용(2015~, 규칙 고정 후) | 11 | 11 | 11 |
| hold-out(2000 전, 규칙 고정 후) | 20 | 16 | 16 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 실패는 `scripts/cit19/*_fail.txt`(고정 후 고치지 않음).
hold-out에는 1999년 전 사업연도만 있다. 그런데도 통상성 요건을 둔 `calibrated`와 두지 않은 `literal`의 결과가 같다.
통상성이 결론을 가른 구법 사건이 표본에 없었다(구법 하 법원이 통상성을 따졌는지는 판단할 수 없다).
hold-out 실패는 자기 행사 경비를 기부금으로 주장(83누4), 앞선 처분으로 낸 세금(84누34), 남이 부담할 지연이자(88누6412),
대응비용 미입증 환송(90누10179)이다. 추출 필드가 이 이유들을 담지 못했다.

보정용 실패: 2005두12251-2(입증 부족), 2013두673-1(자본거래).
