# 교통사고처리 특례: 반의사불벌·보험 특례와 배제 사유 (교통사고처리 특례법 §3②·§4)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Crim/TrafficAccident.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Crim/TrafficAccidentLaws.lean` | 예시(단서 사유 시행일, 중상해 2009/2010) |
| `VerifiedJudgeKr/Crim/TrafficAccidentCalibration.lean` | 보정용 판례 |
| `TrafficAccidentValidation.lean`, `TrafficAccidentHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/traffic3/tsv_from_extract.py`, 생성 `scripts/traffic3/gen.sh`.
음주운전 자체는 `docs/dui44`가 다룬다.

## 선별

참조조문에 교통사고처리 특례법 제3조·제4조가 있는 형사 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 29건,
검증용 2015년 이후 21건, hold-out 2000년 전 131건 중 45건 무작위(seed 4) 추출(규칙 고정 후).

## 규칙

`lawful` = 공소 제기 가능. 특례 배제(사망 ∨ 도주 ∨ 단서 각 호 해당) ∨ (처벌불원 없음 ∧ (보험 미가입 ∨ 중상해)).
- 단서 각 호 시행일(사고일 기준): 1~8호 1982, 보도침범·승객추락 1993. 7. 1., 어린이보호구역 2009. 12. 22., 화물 낙하 2017. 12. 3.
- 중상해의 보험 특례 배제: `literal`은 법률 문언(제9941호, 2010. 1. 25.), `calibrated`는 헌재 2009. 2. 26. 2005헌마764 위헌결정일
  (헌재 결정은 legalize-kr에 없어 일반 지식으로 넣었다. 검증 필요).
- 보험 가입이 적혀 있지 않으면 가입으로 본다. `calibrated`는 처벌불원이 쟁점인데 보험이 적혀 있지 않으면 미가입으로 본다(2012도568).
- 단서 사유의 요건 충족(중앙선 침범의 부득이성, 직접 원인 등)은 판결의 판단(`exceptionMet`)으로 입력받는다.

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 22 | 20 | 21 |

실패는 `scripts/traffic3/*_fail.txt`(고정 후 고치지 않음). 중앙선 침범 여부 심리미진 환송(2003도8145) 1건.
