# 양도소득 과세대상 자산 (소득세법 §94, 구 §23)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/CapitalAsset.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/PIT/CapitalAssetLaws.lean` | 예시(자산 종류별 과세 시작일, 상장주식) |
| `VerifiedJudgeKr/PIT/CapitalAssetCalibration.lean` | 보정용 판례 |
| `CapitalAssetValidation.lean`, `CapitalAssetHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/pit94/tsv_from_extract.py`, 생성 `scripts/pit94/gen.sh`.
'양도' 해당 여부는 `docs/pit88`, 양도가액 산정은 `docs/pit96`이 다룬다.

## 선별

참조조문에 소득세법 제94조·구 제23조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 53건(과세대상 자산 쟁점 15건),
검증용 2015년 이후 12건, hold-out 2000년 전 451건 중 45건 무작위(seed 94) 추출(규칙 고정 후).

## 규칙

양도소득세 적법 = 열거 자산 ∧ 그 자산의 과세 기간·요건 ∧ 사업소득 아님. 날짜 조건은 버전표에서 옮겼다(양도일 기준):
토지·건물 1975~, 부동산에 관한 권리 1979~(임차권은 등기), 기타자산 1979~(시행령 요건), 비상장주식 1991~,
상장주식 1999~2000 대주주, 2001~ 대주주 ∨ 장외 양도, 파생상품 2016~, 열거 밖 자산은 과세하지 않음.
- `calibrated`: 상장주식 대주주 여부를 판결이 확정하지 않으면 판단 유보.
- 대주주 지분율·시가총액 기준(시행령 제157조, 46개 버전)과 기타자산 비율 요건은 판결의 판단(`major`, `requirements`)으로 입력받는다(가정).
- 신탁 수익권(2021~), 이축권(2020~), 해외주식(2020~)은 별도 자산 종류로 두지 않았다(표본 없음).

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 15 | 13 | 14 |

실패는 `scripts/pit94/*_fail.txt`(고정 후 고치지 않음). 해외 예탁기관 명의 주식(DR, 2011두18557)은 모형 밖이다. 보정용 표본이 15건으로 작다.
