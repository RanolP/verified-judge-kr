# inh13 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/Gift/EstateBase/Rules.lean`, 목록: `docs/inh13/rules.json`. 사람 검토 전이다.

## 결론 술어

| 갈래 | lawful | unlawful |
|---|---|---|
| 제13조 사전증여 가산 | `GiftAdded w` | `¬ GiftAdded w`, `GiftExcluded w`(제2·3항), `ExcessIgnoredWrongly w`(음수 잔액) |
| 제15조 추정상속재산 | `Presumed w` | `¬ Presumed w`, `SmallShortfall w`(시행령 제11조 제4항) |
| 제14조 공제 | `¬ Deductible w` | `Deductible w`, `ResidentDeduction w`(약한 목표), `LaterCorrection w`(후발적 경정청구) |

`ResidentDeduction w`는 제14조 제1항 항목 요건만 말한다. 판결문에 피상속인이 거주자라는 문장이 없으면 `Deductible w`를
증명할 수 없어서 둔 약한 목표다(`weak_goals`). 공제 부인 쪽은 `not_deductible_of_not_resident_rule`로 거주자 여부 없이
`¬ Deductible w`가 나온다.

## 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력 | 새 구조 |
|---|---|
| `kind` | 없앰. 갈래마다 결론 술어가 따로 있다 |
| `deathLo`/`deathHi`(선고일·표기에서 만든 구간) | 원자 사실 `death`(판결문의 상속개시일), `lawBefore`(쟁점 조문의 "제n호로 개정되기 전의 것" 표기). 판은 `verIn`이 고른다. 선고일은 쓰지 않는다 |
| `giftDate`, `doneeHeir` | 원자 사실 `giftTiming`(날짜 / "k년 이내" / "k년 전보다 앞섬"), `donee`(상속인·대습상속인·이혼한 배우자·그 밖). 상속인 여부는 `Donee.isHeir` 규칙 |
| `withinPeriod` | 날짜가 있으면 `GiftInPeriod`·`ActWithin`이 계산. 날짜가 없거나 구법 원문이 없는 경우만 평가적 원시 술어 `inStatutoryPeriod` |
| `giftProven` | 원자 사실 `giftMade`(법원이 증여 사실을 인정했는지) |
| `excluded` | 조문별 평가적 원시 술어 `nonTaxableGift`(제46조), `untaxedContribution`(제48조①·제52조·제52조의2①, 제5582호부터), `aggregationExcludedGift`(제47조①, 제7010호부터). 판은 `GiftExcluded`가 가른다 |
| `domestic`, `resident` | 원자 사실 `giftDomestic`, `resident`(Option) |
| `deficit`, `floored` | 원자 사실 `debtsExceedEstate`, `excessTreatedAsNil`. 판은 `FloorOn`/`FloorOff` |
| `amt1y`, `back1y`, `amt2y`, `back2y` | 원자 사실 그대로(`redeposit1y/2y`). 차감은 `Net` 규칙(인출일 때만) |
| `thresholdMet` | 없앰. `ThresholdMet` 규칙이 금액·시기에서 계산한다 |
| `usageClear` | 평가적 원시 술어 `usageUnclear` |
| `unexplained`, `included` | `unexplained u`는 평가적 원시 술어(용도가 명백하지 않은 금액이 u라는 판단). `included`(처분의 산입액)는 없앰. 산입액 규칙은 `PresumedAmount`로만 둠 |
| `item` | 원자 사실 `item`. 금융기관 대출은 `bankLoan 명의`, 다른 연대보증인 부담 부분은 `coGuarantyShare`로 나눔 |
| `proven` | 원자 사실 `owed`(법원이 채무 부담·납부의무·지출 사실을 인정했는지) |
| `namedBorrower`, `sham` | `Item.bankLoan`의 인자(사실)와 평가적 원시 술어 `sideDeal` [법리 2008두13569] |
| `principalInsolvent` | 평가적 원시 술어 `principalInsolvent` [법리 2003두9886 등] |
| `laterFixed`, `refusal` | 원자 사실 `creditorJudgmentFinal` + 평가적 원시 술어 `laterNoRecourse`, 결론 `LaterCorrection` [법리 2008두10133] |
| `security`, `businessBooks`, `relatesAsset` | 원자 사실 `security`, `inBusinessBooks`, `relatesToEstate`. 담보 종류의 판별은 `SecurityOk` |
| `funeralSpent`, `shrineSpent`, `funeralAllowed` | `funeralDirect`, `funeralShrine`과 `FuneralAllowance` 규칙. 장례비용 해당 여부는 평가적 원시 술어 `funeralInScope` |

`Bool` 사실 필드(`giftMade`, `owed` 등)는 "법원이 그 사실을 인정했다/인정하지 않았다"를 적는다. 증명 부족으로 배척한
경우도 `false`다. 증거 평가의 결과이지 법적 평가는 아니라고 보아 값 필드로 두었다. 검토자가 달리 보면 `evaluative`로 옮기면 된다.

## 가져오지 않은 옛 보정·처리

- `officeDeducted = true`이면 무조건 `lawful`(2005두13148-3에 맞춘 것). 조문·법리 근거가 없어 뺐다.
- "판결이 적지 않은 요건은 다툼 없는 것으로 본다"(`getD true`). 새 구조에서는 문장이 없으면 미증명이다.
- 상속개시일이 없을 때 선고일로 상한을 잡는 구간 처리.
- `deathLo < 19970101`이면 계산 없이 `thresholdMet`·`usageClear`만 쓰던 처리. 구법 기간·금액은 판결문이 인용한 조문 내용으로 옮겼다(아래).
- 보증채무 증명책임을 "인정 여부가 없으면 공제 불가"로 처리한 것. 새 구조는 `¬ w.principalInsolvent` 판단 문장이 있어야 한다.
- 보증채무·대출명의자·후발적 경정청구 법리는 판결문에 실제로 있어 `[법리]`로 가져왔다.

## 조문으로 확인하지 못한 점

1. 구 상속세법(법률 제5193호 전) 제4조·제7조의2 원문이 법령 저장소에 없다(이력도 1건뿐). 제7조의2의 "1년·5천만 원"
   (88누3185, 89누3311, 92누4413)과 "2년·1억 원"(94누9719, 97누5480)은 판결문이 조문 내용으로 적은 것을 옮겼다.
   둘의 경계를 법률 제4283호(1991. 1. 1. 이후 상속개시분)로 본 것은 판결문 표기와 94누15929(1990. 10. 사망, 5천만 원)·
   94누9719(1991. 4. 사망, 1억 원)에서 추정한 것이다. 제4283호 부칙은 보지 못했다.
2. 1991~1996년 상속개시분의 사전증여 합산기간을 5년·3년으로 둔 것(`Gift53`)은 조문 대조 전이다. 1990년 개정 전
   (`GiftOld0`)은 77누304가 "1년", 96누7441이 "3년"을 말해 판이 여럿이어서 계산하지 않고 `inStatutoryPeriod`로 받는다.
3. 구 상속세법의 비거주자 공제 규정, 장례비용 금액(97누669가 인용한 "200만 원 미만이면 200만 원")은 규칙에 없다.
   `NonResidentDeduction`은 1997년 이후 조문이다. 구법 비거주자 사건에 `¬ Deductible w`를 쓰면 안 된다.
4. 시행령 제11조 제4항 후단(대통령령 제17828호)의 판은 시행령 표기를 따로 받지 않고 같은 날 시행된 법률 제6780호 표기로 갈음했다.
   시행령 제9조 제2항 제2호(제17459호)는 상속개시일로만 가른다.
5. 법률 제10366호(타법개정)는 적용례가 없어 시행일(2012. 6. 11.) 이후 상속개시분으로 보았다.
6. `data/statutes`에는 조문별 `index.tsv`(공포번호·시행일·sha256)만 있다. 조문 내용은 현행 `법률.md`·`시행령.md`와
   `versions.md`의 버전표, 부칙 절로 확인했다. 옛 판의 문언(예: 제5193호 제13조 제3항)은 `versions.md`에 기댔다.
7. 기간 계산은 `YYYYMMDD`에 연 단위(10000)를 더하는 방식이다. 기간 끝 하루와 2월 29일은 가르지 않는다.

## 규칙이 다루지 않는 것

- 제15조 제2항(비금융 채무의 변제의무 없음 추정), 시행령 제11조 제2항 각 호(용도 불명 사유 다섯 가지)와 제5항(재산종류 구분.
  금액 필드가 이미 종류별이라고 본다).
- 용도 입증책임(92누4413은 "실질적인 입증책임의 전환"이라고 한다)과 83누710의 자금출처 추정은 사실인정 방법이어서 규칙으로 옮기지 않았다.
- 가산·공제할 금액의 크기. `PresumedAmount`, `FuneralAllowance`는 정의만 있고 목표에는 없다. `AddedValue`는 가산액을 다툰 2012두720의 목표에만 있다.
- 판을 정할 표기도 상속개시일도 없는 판결(예: 2006두9207은 "상속세 및 증여세법"이라고만 적고 사망일이 없다)은
  `FloorOff` 등이 증명되지 않아 미증명이 된다.

## 시범 3건

| 사건 | 쟁점 | 결과 |
|---|---|---|
| 2001두5255 | 인출금 추정(unlawful) | `¬ Presumed w` 증명. 인정사실 4, 판단 전제 0. 표기 제5582호 → 1년 2억 원, 인출 714,741,146 − 예입 892,665,682 < 2억 |
| 2012두720 | 이혼한 배우자에 대한 증여 가산(lawful) | `GiftAdded w ∧ AddedValue w 469200000` 증명. 인정사실 6, 판단 전제 0 |
| 97누5367 | 보증채무, 다른 연대보증인 부담 부분(unlawful 2) | 둘 다 약한 목표 `ResidentDeduction w` 증명. 판단 전제 1개, 2개(변제불능). 거주자 문장이 없다 |

97누5367-2 때문에 `Item.coGuarantyShare`와 `coGuarantorInsolvent`를 더했다. 2001두5255 때문에 판 선택을 "표기 먼저,
없으면 상속개시일"로 바꿨다(상속개시일이 판결문에 없고 표기만 있는 판결이 많다).

## 검토에서 고친 것

- `unexplained`를 값 필드(`Option Won`)에서 평가적 원시 술어(`Won → Prop`)로 옮겼다. 용도가 객관적으로 명백한지의 판단이
  금액에 들어 있어 `usageUnclear`와 같은 성격이다. `SmallShortfall w`는 이제 판단 전제(`w.unexplained u`)가 있어야 증명된다.
- `excludedGiftProperty` 하나로 받던 제13조 제3항을 조문별 술어 셋으로 나누고 판(제5193호·제5582호·제7010호)을 규칙에 넣었다.
  종전에는 주석에만 판이 적혀 있고 규칙은 판을 가리지 않았다.
- 제14조 제1항 제3호 괄호(합산기간 안의 증여채무 제외)를 `ResidentDeduction`의 증여채무 요건에 넣었다(`¬ GiftInPeriod w`).
  종전의 `DeductionExcepted`는 어느 결론에도 이어지지 않아, 합산기간 안의 증여채무도 `Deductible w`가 증명되었다.
  `not_deductible_of_giftDebt_inPeriod` 정리를 더했다.
- `Since10366`의 표기 경계를 10366에서 11130으로 고쳤다. 제10366호는 2010. 6. 10. 공포, 2012. 6. 11. 시행이고 그 사이에
  제10411호·제11130호 개정이 있어, "제11130호로 개정되기 전의 것"은 아직 그 담보권이 들어가지 않은 판이다.
- 2012두720의 `[법리]` 표시를 고쳤다. 판결문에는 "상속인인지는 상속개시 당시를 기준으로 본다"는 일반 법리 문장이 없고,
  "상속개시 당시에는 이혼으로 상속인이 아니어서"라며 제2호를 적용했을 뿐이다. 주석과 `heir_at_death` 설명을 그에 맞췄다.
- 시범 2012두720의 `f6`(증여 당시 가액) 출처를 대법원 판단 문장에서 원심 인정사실 문장으로 바꿨다.

고치지 않고 남긴 점:
- `GiftAdded`·`Presumed`는 본문 요건만 말하고 제외 사유(`GiftExcluded`, `SmallShortfall`)가 없다는 것까지는 말하지 않는다
  (cit52의 `Denied`/`Excepted`와 같은 꼴).
- 시범 2012두720에서 법원이 다툰 것은 가산액(배우자증여공제 차감 여부)이어서 목표를 `GiftAdded w ∧ AddedValue w 469200000`으로
  넓혔다(2026-12-25). `AddedValue`의 "공제액을 빼지 않는다"는 이 판결에서 온 [법리]라, 이 증명은 그 법리를 적용한 결과가
  증여 당시 가액과 같다는 것까지만 말한다.
- 인출(`withdrawal`)은 예입액(`redeposit1y/2y`)이 판결문에 있어야 `ThresholdMet`이 증명된다.
- `giftMade`·`owed`(Bool)는 사실인정 결과로 보아 값 필드로 두었다. 구법 비거주자 공제는 1997년 조문으로 계산된다(대조 전).

## 2027-01 규칙 추가
- `GrossWithdrawalOvercounts`: 2년 이내 인출금 합계를 그대로 산입하면 잘못이고 인출 후 입금액을 빼야 한다(구 상속세법 제7조의2 제1항). 법리는 97누5480뿐 아니라 2000두1232, 2004두3625, 2001두5255에도 있다. 순인출액의 산입이 정당하다는 부분은 말하지 않는 약한 목표다. 97누5480-2.

## 2027-01 강도 점검

바꾼 규칙
- `spent`(법원이 인정한 사용처)와 `UsageUnclear`: 피상속인이 진 채무의 변제에 쓰인 사실이 인정되면 용도가 명백하고, 입금 사실만 있고 채무가 확인되지 않으면 명백하지 않다. `Presumed`가 이것을 쓴다. 89누3311-1, 92누10197-2, 97누20335-1에서 용도에 관한 판단 전제가 없어졌다.
- `years31`: 법률 제4283호 개정 바로 앞 판의 합산기간(상속인 3년, 그 밖 1년)을 92누1230·93누8092가 옮긴 조문에서 가져왔다. 96누7441-3의 판단 전제가 없어졌다.
- `Item.severance`: 근속 1년 미만이면 법정 퇴직금 채무가 없다(구 근로기준법 제28조 단서). 83누145-2의 판단 전제가 없어졌다.
- `bankLoan`에 남은 대출금이 있다는 요건을, `LaterCorrection`에 당초 처분에서 공제되지 않았다는 요건을 더했다.
- `GiftAddedPart`(약한 목표)를 두었다. `old_law_quoted`는 `old_law_1y50m`, `old_law_2y100m`으로 나누고, `heir_at_death`에서 `gift_full_value`를 떼어 냈다.
- 85누928-1과 89누1490-2는 결론 문장을 전제로 받던 것이라 미증명(순환)으로 내렸다.

사람이 볼 점
- 83누145-2: 판결문은 근로기준법을 들지 않는다. 퇴직금을 법정 퇴직금으로 읽은 것이 맞는지.
- `named_borrower`의 독립 근거 2008다7772는 대출서류에 직접 서명한 제3자에 관한 민사 판결이다.
- 거주자 문장이 없는 `ResidentDeduction` 목표에 `goal_matches`를 적은 것(2008두13569-2, 97누5367-2)은 비거주자라는 사정이 주장도 판단도 없었다는 까닭이다.

검토에서 바꾼 것 (2027-01)
- 2003두9886-3·-5, 2005두5604-4, 2008두13569-1, 97누5480-3을 미증명(순환)으로 내렸다. 망인이 채무를 졌는지가 상고로 다툰 바로 그 점이고, 그 답(`owed`)이 목표와 같은 말이다. 85누928-1, 89누1490-2와 같은 기준이다.
- 97누20335-1: 구절은 차용금을 누가 빌렸는지 적지 않는다(건물은 망인과 원고들의 공동 신축). 망인의 채무 변제에 쓰였다는 것을 판단 전제로 옮겼다.
- 83누145-2: 근속 1년 미만의 퇴직금이 확정될 수 있는 채무도 아니라는 걸음은 이 판결에만 있어 `severance_under_year`로 적었다.
