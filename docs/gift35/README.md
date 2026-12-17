# 저가양수·고가양도에 따른 이익의 증여 (상증세법 제35조)

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Gift/LowHigh.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Gift/LowHighLaws.lean` | 일반 성질(2004년 전 비특수관계 비과세, 문턱 예시) |
| `VerifiedJudgeKr/Gift/LowHighCalibration.lean` | 보정용 판례 |
| `LowHighValidation.lean`, `LowHighHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/gift35/tsv_from_extract.py`, 생성 `scripts/gift35/gen.sh`.

## 규칙

- 특수관계 거래: 차액 ≥ 시가×30% 또는 ≥ 1억원(2003년까지)·3억원(2004년부터). 1997. 11. 9.까지 고가양도는 대가×30%.
- 비특수관계 거래: 2004. 1. 1. 이후 양수·양도분부터, 거래 관행상 정당한 사유 없이 차액 ≥ 시가×30%.
- 제외 재산(전환사채등, 상장주식 장내거래 등)은 `excluded`.
- `calibrated`: 시가가 입증되지 않으면 과세 불가, 비특수관계 거래의 정당한 사유 부존재는 과세관청이 증명(명시 없으면 `undetermined`).
- 가정: 1997년 전 구 상속세법 조문이 legalize-kr에 없어 1997년 규칙을 적용한다. 금액은 주당 단가일 수 있어 공제액(증여재산가액)은 모형 밖.

## 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 15 | 9 | 9 |

## 한계

- 문턱 미달 판결이 시가·대가를 적지 않으면 판정할 수 없다(보정 실패 2건).
- 거래 유형(포괄적 교환 등 제35조 비적용 거래)은 입력이 없다.
- 시가 산정(보충적 평가, 매매사례가액) 쟁점은 대부분 `kind other`로 빠진다.
