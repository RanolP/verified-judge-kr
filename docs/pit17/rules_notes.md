# pit17 규칙 노트 (2026-12-25, 새로 설계. 옛 WIP 초안은 근거로 쓰지 않음)

## 옛 Bool 입력이 무엇으로 바뀌었나
- `holder`, `formSale`(→`soldToIssuer`), `treasuryHeld`, `excess`(→`allotted`/`proRata`/`overProRata`), `bonusParInCost`(→`bonusSource`와 규칙): 원자 사실.
- `cancelled`·`cancelPurpose` → 평가적 술어 `partOfReduction`. `attributed` → 평가적 술어. `gain` → 금액 비교(`received`/`cost`) 또는 평가적 술어 `gain`.
- `formal`, `revalCorp`, `reserveExcl`, `qualified`, `marketAbovePar`, `orgChange`: 해당 쟁점을 증명하는 판결이 없어 두지 않았다.

## 판결 하나에만 맞춘 술어
- `CostUpheld`(2026두31230), `KrwBasis`(2000두3924), `MarketValued`(2006두3711), `BonusIncluded`(92누4116-3).
- `AlwaysTaxable`의 `transferGain`(2026두30733): 상법 자본준비금 열거에 들지 않는다는 것은 가정이다.

## 조문 대조
- 대조함(legalize-kr, sha256 검증): 소득세법 제26조(법률 제2705·3793·4281호 판), 제17조(제5031·5580·7837호 판), 제18조(제4281호 판), 시행령 제27조(대통령령 제14467호 판).
- index.tsv 없이 본문만 읽음: 구 소득세법 시행령 제50조(제14083호 판), 법인세법 시행령 제14조(제16810호 판).
- 확인 못 함(가정): `DeemedDividend`의 소각·감자 가지는 사유일이 1975. 1. 1. 이후임을 전제한다(날짜를 요구하지 않는다). `ParValued`의 `oldSection26` 가지는 1994년까지 시행령 제50조 문언이 같았다고 본다(1993-12-31 판만 확인).
  `MarketValued`의 끝 경계 2006. 2. 9.는 2006두3711의 "개정되기 전의 것" 표기를 따랐다.
- `CostUpheld`의 원 미만 버림은 가정이다.

## 옮기지 않은 것
- 자본준비금·재평가적립금 전입의 과세/제외 시기표(1975~1979년에는 제외 규정이 달랐다). 이 재원의 전입 자체를 과세로 판단하는 증명은 없다.
- 재평가적립금 토지분 안분 법리(2003두9596). 사건에 토지분이 섞였다는 인정 문장이 없어 규칙을 만들어도 증명에 쓸 수 없었다.
- "특별한 사정이 없는 한"(2003두1059), "조약·국내법의 특별한 규정"(2000두3924) 예외.
