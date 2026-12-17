# 손익 귀속시기 (법인세법 §40·§43, 구 법인세법 §17, 시행령 §68~§71)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Timing.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/CIT/TimingLaws.lean` | 예시 |
| `VerifiedJudgeKr/CIT/TimingCalibration.lean` | 보정용 판례 |
| `TimingValidation.lean`, `TimingHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/cit40/tsv_from_extract.py`, 생성 `scripts/cit40/gen.sh`.

## 선별

참조조문에 법인세법 제40조·제43조(구 제17조)가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 39건, 검증용 2015년 이후 24건,
hold-out 2000년 전 34건(규칙 고정 후 추출).

추출 관례: 첫 추출(v1)에서 손금 부인 사안의 사실 필드가 납세자 주장 연도를 가리키는 것과 과세관청 귀속 연도를 가리키는 것이 섞여,
규칙 고정 전에 `perspective` 필드를 추가하고 보정용을 다시 추출했다(v2만 사용).

## 규칙

그 연도가 귀속 연도로 맞는가(`yearOk`) = 권리 확정 ∧ 시행령 귀속시기. 과세관청 귀속 연도면 맞을 때 적법, 납세자 주장 연도면 틀릴 때 적법.
- `calibrated`: 기업회계기준·관행을 존중할 사안(`accounting = true`)이면 납세자 회계처리 연도가 귀속 연도(과세관청의 다른 연도 귀속은 위법).
  납세자 주장 연도에 장부 계상이 없어 존중할 수 없으면(`accounting = false`, 결산조정 대손 등) 그 연도 손금은 부인된다.
- 시행령 귀속시기 규정의 시기별 변화(`versions.md`)는 추출이 '시행령 귀속시기에 맞는가'를 판단으로 입력받으므로 날짜 조건으로 두지 않았다(가정).
- 후발적 사유(`laterEvent`)는 보정용에서 적법·위법·미정이 섞여 규칙에 넣지 않았다.

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 35 | 28 | 30 |

실패는 `scripts/cit40/*_fail.txt`(고정 후 고치지 않음). 후발적 사유(가격 인하·계약 해제) 4건, 익금·손금 동액 산입으로 과세표준 불변(2004두8170)은 모형 밖이다.
