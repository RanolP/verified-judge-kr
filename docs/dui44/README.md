# 음주운전·음주측정거부 (도로교통법 §44·§148의2, 구 §41·§107의2)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Crim/DrunkDriving.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Crim/DrunkDrivingLaws.lean` | 예시(0.05%→0.03%, 도로 외 운전, 측정거부) |
| `VerifiedJudgeKr/Crim/DrunkDrivingCalibration.lean` | 보정용 판례 |
| `DrunkDrivingValidation.lean`, `DrunkDrivingHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`(무시할 파일 목록 포함), 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`,
변환 `scripts/dui44/tsv_from_extract.py`(농도는 1/1000% 정수), 생성 `scripts/dui44/gen.sh`.

## 선별

참조조문에 도로교통법 제44조·제148조의2·구 제41조·구 제107조의2가 있는 형사 대법원 판결(사건번호 중복 제거; 면허 취소 행정사건은 이 선별에 없다).
보정용 2000~2014년 52건, 검증용 2015년 이후 39건, hold-out 2000년 전 26건 전부(규칙 고정 후 추출).

## 규칙

`lawful` = 죄 성립. 공통: 운전 ∧ (도로 ∨ 2011. 1. 24. 이후).
- 음주운전: 인정 농도가 있으면 기준치 이상(2019. 6. 24.까지 0.05%, 2019. 6. 25.부터 0.03%) ∧ 증명, 없으면 증명 여부(상승기·위드마크).
- 측정거부: 1981. 4. 1. 이후 ∧ 주취 상당 이유 ∧ 불응. `calibrated`는 측정 요구가 적법해야 한다(위법 체포 중 요구 불응은 불성립, 2004도8404·2012도11162).
- 법정형 구간(0.05/0.1/0.2 → 0.03/0.08/0.2)과 재범 가중(헌재 위헌결정 포함)은 성립 여부가 아니라 다루지 않는다(`versions.md` §3).

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 48 | 46 | 48 |

보정용 표본에서는 날짜 조건(기준치 변경·도로 외 포함)을 가르는 사례가 없었다. 검증용(2019년 이후 행위)에서 처음 시험된다.
