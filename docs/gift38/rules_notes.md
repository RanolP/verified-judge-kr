# gift38 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/Gift/CapitalDeal/Rules.lean`, 어휘·목표: `docs/gift38/rules.json`.
결론 술어는 `Taxable w`(처분 근거 규정의 본문 요건을 갖췄다), `¬ Taxable w`, `Excepted w`(단서·제외 규정)다.
`Taxable w`는 `InForce`(규정이 있던 시기) ∧ `Fits`(거래 형식) ∧ `Req`(규정별 요건)이고, 일반 규정을 근거로 한 처분은
증여 개념(`giftConcept`) ∧ 한계 법리(`WithinLimits`)다.

## 옛 Bool 입력이 바뀐 곳

| 옛 입력(`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `kind`, `sub` | `basis`(처분 근거 규정), `deal`(거래 형태), `allot`, `corpAct`, `cbClause`. 저가·고가는 `price`·`market`에서 `Below`·`Above` | 원자 사실 + 규칙 |
| `date`(없으면 구 법 표기 시행 전날로 채움) | `giftDate`, `lawBefore`, `decreeBefore`. 표기가 있으면 공포번호로, 없으면 증여일로 `lawOn`·`lawOff`·`decreeOn`·`decreeOff`. 날짜를 채워 넣지 않는다 | 원자 사실 + 규칙 |
| `relation` | `ties`(직계존비속·배우자·형제자매·사용인·30% 출자 법인)에서 `Related`. 그 밖의 관계는 `relatedHeld` | 규칙 + 평가적 원시 술어 |
| `justCause` | `justCause` | 평가적 원시 술어 |
| `txExists` | 없앰. 거래가 있었다는 사실은 `deal`을 옮기는 인정사실로 받는다 | 원자 사실 |
| `shareExchange` | `deal = .shareExchange`와 `Fits`(증자·제35조에 맞지 않음, [법리]) | 원자 사실 + 규칙 |
| `holderBp`, `holderPar` | `holderPermille`, `holderPar` → `Major` | 규칙 |
| `gain`, `ratioBp` | `gain`, `gapPermille` → `AmountOrRatio`, `Threshold2004`, `ListingThreshold`, `ReorgGain` | 규칙 |
| `before`, `after`(부호), `negPartTaxed` | `valueBefore`, `valueAfter`, `taxedPerShare`(금액) → `ShareGain`, `BothNonPos` | 규칙([법리]) |
| `method`(transactionShare, otherProvision) | 없앰. 시행령 제31조 제6항 무효는 `SpecGain`의 시기 구분으로, 다른 조문 산식 유추 금지는 `UseGain`이 시가(`market`)를 요구하는 것으로 옮겼다 | 규칙([법리]) |
| `preBasis` | 없앰(평가 기준 시점은 평가 영역 `docs/inh60`) | — |
| `issuerListed`, `publicOffering` | 같은 이름의 원자 사실 → `OfferingExcluded` | 규칙 |
| `deemed`(yes/no/unresolved) | `deemedOffering` | 평가적 원시 술어 |
| `corp`(loss, dormant, controlled, notSpecific) | `lossTwoYears`, `dormant`, `carryoverLoss`, `lossToGiftDate`, `controlPermille` → `SpecCorp` | 규칙 |
| `currentLoss` | `lossToGiftDate`(개시일부터 증여일까지 손금 > 익금, 2014두5392) | 원자 사실 |
| `acquire`, `listing` | `acqDate`, `eventDate` → `Within`, `Timely`. 취득 경위는 `acq` → `AcqFits` | 규칙 |
| `avoidance` | 없앰(요건이 아니다) | — |
| `dispDate` | 없앰(2006두19693이 부칙 제6조의 효력을 부인했으므로 쓰지 않는다) | — |

새로 둔 평가적 원시 술어: `viaUnderwriter`(인수인 해당), `reorgLike`("사업양수도 등"), `riseLike`, `lacksMeans`,
`similarCorpDeal`, `giftConcept`, `art35Met`(제35조 요건, 다른 영역), `largeAltMet`.

## 가져오지 않은 옛 보정

- "판결이 적지 않은 요건은 다툼 없는 것으로 본다"(`given`, `none → true`). 새 구조에서는 구절이 없으면 미증명이다.
- 증여일이 판결문에 없을 때 구 법 표기의 개정 시행 전날을 증여일로 넣던 것.
- 파기환송 판결에서 대법원이 선언한 법리 방향을 결론으로 적던 것. 결론은 판결문에서 다시 확인한다.
- `comparesShareValue`로 증자·현물출자에까지 "거래 전 부수 → 0원" 보정을 넓히던 것. 증자에는 2003두11872가 말한
  "증자 후에도 영 이하인 부분"만 `Excepted`(`BothNonPos`)로 두었다.
- `preBasis = afterEvent`이면 위법으로 보던 분기(2007두5110). 평가 기준 시점의 문제여서 이 규칙에 넣지 않았다.
- `deemed = unresolved → undetermined` 분기. 법원이 결론을 내지 않은 쟁점은 `court_undetermined`로 남는다.
- 특정법인 범위에서 `corp`가 없으면 해당하는 것으로 보던 기본값, `controlBp`가 없으면 기준을 채운 것으로 보던 기본값.

판례 법리로 남긴 것은 모두 `rules.json`의 `doctrines`에 출처 사건번호와 함께 적었다.

## 조문으로 확인하지 못한 점

- legalize-kr 저장소의 이력이 얕아(커밋 1개) 옛 조문 본문을 볼 수 없었다. 현행 조문과 판결문이 인용한 옛 조문 내용,
  `versions.md`의 버전표로만 확인했다. 아래 날짜·금액은 `versions.md`에서 옮긴 것이고 옛 조문과 직접 대조하지 못했다:
  합병 1억→3억원(2000), 증자 미배정·감자 1억→3억원(2004), 상장 이익 5억→3억원(2004), 구 시행령 제31조의2 도입일(1997. 11. 10.),
  제39조 직접배정에 특수관계가 필요했던 시기(~2000), 특정법인 50%(2014)·30%(2020), 각 규정의 도입일.
- 제45조의3: 정상거래비율(30%, 중소·중견 50%, 중견 40%)과 한계보유비율(3%, 10%)은 현행 시행령 제34조의3에서 확인했다.
  개정 시점(2014. 1. 1., 2018. 2. 13.)은 현행 조문의 개정 연혁 표시만 보고 정했다. 2012~2013년 판은 확인하지 못했다.
- `MarkedGap`("현저히 낮은·높은 대가" = 30% 또는 3억원)은 현행 시행령 제34조의5 제7항이다. 옛 판은 확인하지 못했다.
- 제40조의 기준금액(시행령 제30조 제2항: 30% 또는 1억원)은 옮기지 않았다. 그래서 `ConvReq`는 조문보다 약하다.
  제40조 쟁점에서 `Taxable w`를 증명하면 안 된다(이 영역의 제40조 쟁점 결론은 모두 위법이다).
  제40조 제1항 제1호 나목의 모집방법 발행 제외, "인수인으로부터 취득 포함" 괄호가 들어온 시기도 확인하지 못했다.
- 구 제42조 제1항 제3호의 주식전환 이익 기준(1억원으로 추정)은 확인하지 못해 `ReorgGain`은 이익이 양수일 것만 요구한다.
- 2016년 전 재산 무상사용(1억원)·용역(1천만원) 기준은 옮기지 않았다(`UseGain`은 2016년 전 무상에 기준을 두지 않는다).
- 옮기지 않은 요건: 합병의 주권상장법인 합병 제외(시행령 제28조 제1항 단서), 2000년까지 증자 미배정의 대주주 요건,
  특정법인의 상장법인 제외·법인세 상당액 차감·제45조의5 제2항 한도·제3호의2 자본거래, 상장 이익의 정산기준일과
  부정한 방법 특례, 최대주주등 판정, 제39조 제1항 제3호(전환주식, 2017~)와 구 제3호(유사 이익, 2001~2015),
  제45조의3의 지배주주 판정·제외 매출액·대기업 대체 기준(`largeAltMet`로만 받음).
- 특수관계인의 범위(구 시행령 제19조, 시행령 제12조의2·제2조의2)는 모든 판에서 해당하는 관계만 `Tie`로 옮겼다.
  방계 친족(촌수가 판마다 다름), 기업집단, 비영리법인 관계는 `relatedHeld`로 받는다.
- 2008두6813(증여일이 속하는 사업연도의 결손금이 있으면 특정법인)과 2014두5392(개시일부터 증여일까지 손금이 익금을
  넘어야 함)는 표현이 다르다. `SpecCorp`은 2014두5392를 따랐다. 2008두6813은 그 사실 구절이 없으면 미증명으로 남는다.
- 2010. 1. 1.~2016. 2. 4. 특정법인 증여분은 채울 수 있는 이익 요건이 없게 두었다(시행령 무효 판례). 이 기간에 법원이
  처분을 적법하다고 한 쟁점이 있으면 `rule_conflict`가 된다. 2004~2009년 증여분은 2006두19693에 따라 `ShareGain`만 요구한다.

## 시범 3건

| 사건 | 쟁점 | 결과 |
|---|---|---|
| 2020두53224 | 1 (위법) | 증명: 인정사실 4, 판단 전제 1(`¬ Related w`). 한계 법리로 `¬ Taxable w` |
| 2004두4727 | 1 (적법) | 약한 목표 `SpecGain w`만 증명. 특정법인 해당 사실 구절이 없다 |
| 2004두4727 | 3 (위법) | 미증명(`no_facts`): 피고가 주장한 증가분 값이 없다. 부분 증명 있음 |
| 2011두18427 | 1 (위법) | 미증명(`no_facts`): 30% 비율 기준 미달 구절이 없다. 3억원 미달만 부분 증명 |
| 2011두18427 | 2 (적법) | 미증명(`no_facts`): 특수관계 법인 간 합병 구절이 없다. 나머지 요건 부분 증명 |
