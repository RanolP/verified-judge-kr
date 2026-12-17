# 자경농지 양도소득세 비과세·감면 (구 소득세법 §5(6)라, 조세특례제한법 §69)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Farm.lean` | 규칙(`literal`, `calibrated`; 현재 같음) |
| `VerifiedJudgeKr/PIT/FarmLaws.lean` | 예시(8년 문턱, 1991년 재촌 요건, 직접 경작) |
| `VerifiedJudgeKr/PIT/FarmCalibration.lean` | 보정용 판례 |
| `FarmValidation.lean`, `FarmHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/farm69/tsv_from_extract.py`, 생성 `scripts/farm69/gen.sh`.

## 선별

판시사항에 '자경', '직접 경작', '8년 이상'이 나오는 세무 대법원 판결. 보정용 2000~2014년 11건, 검증용 2015년 이후 3건,
hold-out 2000년 전 35건(규칙 고정 후 추출).

## 규칙

- 8년 이상 경작(통산), 직접 경작, 양도일 현재 농지.
- 재촌: 1991. 1. 1. 양도분부터.
- 주거·상업·공업지역 편입·환지예정지 배제: 1989. 1. 1.부터.
- 1994~1998년(구 조세감면규제법)은 원문이 legalize-kr에 없어 1991~1993년 규칙을 이어 쓴다(가정).
- 재촌 거리(20km·30km), 소득 3,700만원 기준, 3년 특례, 상속 통산은 모형 밖(판결의 판단을 불리언 입력으로 받음).

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 7 | 4 | 4 |

## 한계

- 보정 표본이 7건이고 그중 3건은 사실 필드가 비어 있다. 이 영역은 규칙을 보정했다기보다 버전표에서 옮긴 문언 규칙을 검증하는 데 가깝다.
