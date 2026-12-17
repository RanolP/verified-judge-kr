# 원천징수의무: 대상 소득, 지급자, 지급(의제) (소득세법 §127, 법인세법 §73·§98, 구법 대응 조문)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Withholding.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/PIT/WithholdingLaws.lean` | 예시 |
| `VerifiedJudgeKr/PIT/WithholdingCalibration.lean` | 보정용 판례 |
| `WithholdingValidation.lean`, `WithholdingHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/pit127/tsv_from_extract.py`, 생성 `scripts/pit127/gen.sh`.
소득처분 자체(누구에게 무엇으로)는 `docs/cit67`, 소득 구분은 `docs/pit20`이 다룬다.

## 선별

참조조문에 소득세법 제127조(구 제142조)·법인세법 제73조·제98조(구 제59조 등)가 있는 세무 대법원 판결(사건번호 중복 제거).
보정용 2000~2014년 29건, 검증용 2015년 이후 31건, hold-out 2000년 전 45건(규칙 고정 후 추출).

## 규칙

징수처분 적법 = 원천징수 대상 소득 ∧ 원고가 지급자 ∧ 지급(또는 지급 의제).
- `literal`: 판결이 적지 않은 요건은 다툼 없음.
- `calibrated`: 지급자 여부(위임·대리 지급, 실질귀속자)는 판결이 확정하지 않았으면 판단 유보. 보정용에서 지급 위임 사건 2건(2010두21952, 2010두27479)이 이 유형이다.
- 대상 소득 목록, 소득처분 지급 의제일, 법인세 원천징수 세율의 시기별 변화는 `versions.md` §7에 정리했다.
  추출은 '대상 소득인가'를 판결의 판단으로 입력받으므로 날짜 조건으로 두지 않았다(가정). 세율·세액 계산은 다루지 않는다.

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 27 | 21 | 22 |

실패는 `scripts/pit127/*_fail.txt`(고정 후 고치지 않음). 외국 단체의 법인성 심리 환송(2011두4411, 2011두7311), 감면 대상 채권(2006두7904),
원천징수세액 상당액 gross-up(2008두9959)은 모형 밖이다.
