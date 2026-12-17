# 가산세 부과 요건: 의무 위반, 부정행위 중가산세, 고지서 구분 기재 (국세기본법 §47~§47의5, 구 개별세법)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/PenaltyKind.lean` | 규칙(`literal`, `calibrated`; 현재 같음) |
| `VerifiedJudgeKr/NTS/PenaltyKindLaws.lean` | 예시(의무 위반, 부정행위, 고지서) |
| `VerifiedJudgeKr/NTS/PenaltyKindCalibration.lean` | 보정용 판례 |
| `PenaltyKindValidation.lean`, `PenaltyKindHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/nts47/tsv_from_extract.py`, 생성 `scripts/nts47/gen.sh`.
감면의 '정당한 사유'는 `docs/nts48`이 다룬다.

## 선별

참조조문에 국세기본법 제47조~제47조의5가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 32건, 검증용 2015년 이후 29건,
hold-out 2000년 전 23건(규칙 고정 후 추출). 부과 요건 쟁점만 쓴다(정당한 사유만 다룬 쟁점은 제외).

## 규칙

가산세 적법 = 신고·납부 의무 위반 ∧ 고지서에 가산세 종류·산출근거 구분 기재 ∧ (중가산세이면 부정행위 인정).
- 중가산세의 시기·세목별 근거(법인세 1980~1993 일부 30·20%, 1999~ 부당과소 20%·30%; 소득세 2005~ 20%; 2007~ 국세기본법 40%,
  2015~ 국제거래 60%)와 부정행위 정의의 시기별 차이는 `versions.md`에 정리했다. 추출에 세목 필드가 없어 날짜 조건으로 두지 않았다(가정).

## 결과 (규칙 고정 전 보정용)

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 10 | 10 | 10 |

보정용 표본이 10건뿐이라 규칙을 보정했다기보다 법리 구조를 옮겨 적은 것에 가깝다.
