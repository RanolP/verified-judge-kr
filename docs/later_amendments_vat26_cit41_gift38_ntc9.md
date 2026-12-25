# vat26·cit41·gift38·ntc9: 마지막 시기 경계 뒤의 개정 점검 (2026-12-25)

읽기만 했고 규칙·대장·사건 파일은 고치지 않았다. 규칙 판은 vat26 = `fdf9880d`, cit41·gift38 = `8021552d`, ntc9 = `d673e601`. 시작 지시의 `d7911d5e`는 이미 병합돼 있었다. 법령은 legalize-kr.

## 결론

- **틀림 7묶음**: vat26 4(여객운송, 의료보건, 교육, 국가 공급), cit41 1(취득가액 `basis`, 네 사실 유형), gift38 2(특정법인의 결손 요건 두 술어). 반례 10건이 컴파일된다.
- **지금 대장의 증명에 미치는 영향: 없음.** 관련 술어를 쓰는 사건은 모두 개정 전 사실이거나 방향이 같다(아래 표).
- 법률 조문(부가가치세법 §12·§26)을 근거로 한 규칙과 gift38·ntc9의 나머지 대부분은 **확인 못 함**이다. 시간 안에 판을 대조하지 못했다.

"맞음"은 적은 범위의 개정 diff에서 결론을 바꾸는 변경을 못 봤다는 뜻이다. "확인 못 함" 가운데 "미대조"는 원문은 있으나 읽지 않은 것이다.

## 틀림

| 규칙 | 근거 조문 | 규칙의 마지막 경계 | 뒤의 개정 | 잘못된 결론 (반례) |
|---|---|---|---|---|
| `TransportExempt`·`CarFerry` | 영 §31 | 없음 | 18175(2004. 1. 1. 시행) 고속철도 제외 | 2005. 3. 고속철도 여객운송이 `Exempt` (v3) |
| `MedicalExempt` | 영 §29 1호 | 없음 | 22578: 미용 목적 성형수술 제외, 2011. 7. 1.부터(부칙 제1조 단서·제4조) | 2012. 3. 쌍꺼풀수술이 위해 우려 평가만 참이면 `Exempt` (v1) |
| `EducationExempt` | 영 §30 | 없음 | 22578: 무도학원·자동차운전학원 제외, 2011. 7. 1.부터 | 2012. 3. 자동차운전학원 교습이 `Exempt` (v2) |
| `GovernmentSupply` | 영 §38 | 없음 | 18175: 고속철도(2004. 1. 1.), 우정 방문접수 소포(2005. 1. 1.). 19330: 부동산임대·도소매·음식숙박·골프장·스키장 등(2007. 1. 1.). 22932(2011): 의료보건용역 일부 | 2008. 3. 국가가 운영하는 골프장 입장이 `Exempt` (v4). 규칙은 위탁운영만 뺀다 |
| `basis` `.debtSwap` | 법인세법 영 §72② 4의2 | 방법에 시기 구분 없음 | 29529: 적격 출자전환은 채권 장부가액. 2019. 1. 1. 이후 개시 사업연도 | 2020. 3. 적격 출자전환에서 처분의 시가 측정이 `OfficeRight` (c1) |
| `basis` `.gift` | 영 §72② 5의3 | 없음 | 31443: 공익법인이 특수관계 없는 자에게 받은 법정기부금 자산(금전 외)은 기부자 장부가액. 2021. 1. 1. 이후 개시 사업연도 | 2022. 3. 그런 기부에서 시가가 `OfficeRight` (c2) |
| `basis` `.purchase` | 법 §41① 1의2, 영 §72② 1의2 | 없음 | 19193·33265: 외국자회사 인수 주식은 매입가액에서 배당액 등을 뺌. 2023년부터(영의 개별 적용례는 미확인) | 2023. 3. 매입가액이 `OfficeRight` (c3) |
| `basis` `.other` | 영 §72② 6호(지금 6·7호) | 없음 | 26068(2015): 무상할당 배출권 0원. 34266(2024): 배출허용총량 0원 | 2016. 3. 무상할당 배출권에서 시가가 `OfficeRight` (c4) |
| `SpecificLossCorp` | 구 상증법 §41 | 2003. 1. 1. | 12168(2014. 1. 1. 이후 증여분, 부칙 제2조): 지배주주·친족이 지배하는 영리법인도 특정법인(결손 불요) | 2014. 3. 흑자 지배법인 증여에 `¬ SpecificLossCorp` (g1) |
| `LossCorpOk` | 같음 | 위와 같음 | 같음 | 위 사실에 "증여일까지 흑자"면 `¬ LossCorpOk`, 곧 `¬ Lawful` (g2) |

cit41의 c1~c4는 사실 유형(채권 적격, 공익법인, 외국자회사, 배출권)을 담는 필드가 `World`에 없어서 생긴다. `qualified := true`는 합병 등의 적격 필드를 빌려 적은 것이고 `basis`의 `.debtSwap`은 읽지 않는다.

## 사건과 증명에 미치는 영향

| 틀림 | 관련 사건(쟁점) | 영향 |
|---|---|---|
| 여객운송 | 2001두10011-1 (`Exempt`) | 없음. 선박 사건이고 판결이 1998. 12. 개정 전 영을 적용 |
| 의료보건 | 2011두5834-1, 2026두30111-1 (`¬ MedicalExempt`) | 없음. 면세 부정 방향 |
| 교육 | 2007두23255-1 (`¬`), 84누391-1 (부분, `Exempt`) | 없음. 앞은 부정 방향, 뒤는 1981~1982년 |
| 국가 공급 | 2010두3527-1, 2015두48754-2 (`¬`) | 없음. 부정 방향 |
| `basis` | 2012두16084 (`.debtSwap` 사실, 목표 정리 없음) | 없음. 증명이 없다 |
| 특정법인 | 2008두6813-1 (`SpecificLossCorp`) | 없음. 증여일 2003. 12. 29. |

영향 확인은 위 술어 이름을 쓰는 사건 파일을 grep해 결론 방향과 날짜를 본 것이다. 다른 술어를 거쳐(`Exempt`, `Lawful`, `IncidentalExempt`) 닿는 사건은 전수로 보지 않았다.

## 규칙별 판정

### vat26

| 규칙 | 판정 |
|---|---|
| `TransportExempt`, `CarFerry` | 틀림 |
| `MedicalAct`, `QualifiedSupplier`, `MedicalExempt` | 틀림 |
| `EducationExempt` | 틀림 |
| `GovernmentSupply` | 틀림 |
| `TechServiceExempt`, `ForeignTechExempt`, `IndividualTechService`, `QualifiedTechBusiness` | 맞음: 마지막 경계(1999)가 삭제 자체다. 뒤의 재도입은 §35 diff에서 못 봄 |
| `StartedBefore1999`, `StartedFrom2002` | 맞음: 부칙의 개시 기준 |
| `OccasionalService` | 맞음: 1991 삭제 뒤의 재도입(17460)은 `PerformancePayService`가 받는다 |
| `PerformancePayService`, `PersonalService` | 확인 못 함: 18626(2005)은 요건 유지로 보였다. 2013년 뒤 "고용 외의 형태로 타인 사용" 문구의 시행일과 학술연구 범위를 미대조 |
| `FuneralExempt` | 맞음: 2012년까지의 §29 diff에 장의 변경 없음. 2013년 뒤 §35는 미대조 |
| `WasteExempt` | 맞음: 2008년 "감염성"→"의료폐기물" 용어 변경(20478)만 봄. 필드 이름은 옛 용어다. 2013년 뒤 미대조 |
| `CoreFinance` | 확인 못 함: §33·§40이 여러 번 바뀌었고(18175, 21304 등) 내용 미대조 |
| `LeaseFinance` | 확인 못 함: §33 미대조 |
| `QuasiLoanInterestExempt` | 확인 못 함: §33 미대조 |
| `FoodExempt`, `PrimaryOnly` | 확인 못 함: §28·§34 미대조, 별표 본문 없음 |
| `BrinedFoodExempt` | 확인 못 함: 별표 본문 없음 |
| `HousingExempt` | 확인 못 함: 영의 주택 임대 조문 미대조 |
| `Incidental`, `IncidentalExempt` | 확인 못 함: §3 미대조 |
| `AgentBodyExempt` | 확인 못 함: 조특령 §106이 2007년 뒤 여러 번 바뀜(21307, 22037, 22583 등). 제외 업종 미대조 |
| `PublicOrgExempt` | 확인 못 함: 2006년 학술연구단체 추가는 규칙에 없음(앞 검토의 사람 결정 사항). 2015년 뒤 §45 미대조 |
| `ListedGovAgent` | 확인 못 함: 12568(1989. 1. 1.)의 구 §38 목록에서 "인삼경작조합"이 사라지고 인삼협동조합·지정검사기관이 보인다. 경작조합이 이름만 바뀐 것인지 확인할 인삼 관련 법률을 읽지 않았다. 목록 자체도 뒤에 없어지는데 규칙에는 날짜가 없다. **틀림일 가능성이 있어 먼저 볼 것** |
| `AdmissionService`, `LotterySupply`, `BookExempt`, `PublicPhoneExempt`, `BroadcastExempt`, `LandExempt`, `GratisToStateExempt`, `ReturnBenefit`, `DonatedImportExempt` | 확인 못 함: 법률 §12·§26의 판을 대조하지 않았다 |
| `MainExempt`, `Exempt` | 위 규칙의 합이라 위 틀림을 물려받는다 |

### cit41

| 규칙 | 판정 |
|---|---|
| `basis`(`.purchase`, `.gift`, `.debtSwap`, `.other`), 그에 기대는 `OfficeRight`·`OfficeWrong` | 틀림 |
| `basis`(`.selfMade`, `.exchange`, `.deferredRent`), `eraOfDate` | 맞음: 법 §41의 2011·2019 개정과 영 §72의 2014년 3월 뒤 추가 줄에서 이 방법의 측정치 변경을 못 봄 |
| `basis`(`.contributedAsset`, `.mergedAsset`, `.mergerShare`, `.contributionShare`) | 확인 못 함: 29529(2019)의 §72 변경 줄을 모두 읽지 않았다 |
| `InterestIncluded`, `RentSettled`, `GoodwillAcquired`, `LossRealized`, `RevaluationIgnored`, `ClosingIsPresumptive`, `SurtaxInterestIncluded`, `SupplementaryAllowed`, `NotOverSupplementary` | 확인 못 함: 관련 조문(법 §42, 영 §89, 특별부가세 폐지 등) 미대조 |

### gift38

| 규칙 | 판정 |
|---|---|
| `SpecificLossCorp`, `LossCorpOk`(그에 기대는 `LossCorp`, `Lawful`) | 틀림 |
| `CalcOk`, `GainExists`, `BeforeValueOk`, `GainPerShare`, `posPart`, `RawDiff`, `NegativePartExcluded`, `MergerThresholdOk`, `ServiceValuationOk`, `ExchangeFormOk`, `ReorgFormOk`, `ServiceNotLoan`, `NotExemptOffering`, `ListingOriginOk`, `ListingNewShare`, `CauseOk`, `UnderwriterRoute`, `ConvertibleRouteOk`, `GeneralClauseOk`, `LoanClaimOk`, `VoidDecree`, `DecreeOk`, `DeemedDecreeOk`, `ValueIncreaseOk` | 확인 못 함: 2015. 12. 15. 전면 개편 뒤의 §38~§45의5와 영을 조문별로 대조하지 않았다 |

### ntc9

| 규칙 | 판정 |
|---|---|
| `coreItems`, `Required.core`, `Stated`의 공통 사항 | 맞음: 현행 국세징수법 §6①의 여섯 사항이 같다 |
| `OldInheritance`, `Required.statement`, `EffectiveToAll` | 확인 못 함: 1997년 뒤 상증령의 고지 조문 미대조 |
| `BasisOmissible`, `Required.localBase` | 확인 못 함: 2011년 뒤 지방세징수법 계열 미대조. `localBase`에는 끝 날짜가 없다 |
| `Required.incomeBase`, `heirsIncome`, `aggregation` | 확인 못 함: 소득세법 영 §149·§177의 뒤 개정 미대조 |
| `Required.heirs`, `separate`, `separatePenalties`, `separateSurtax`, `Omitted`, `Defective`, `Qualifies`, `PriorCured`, `NotInPrior`, `VoidableOnly`, `OmissionNotVoid`, `BasisByTotals`, `PerPersonSpecified`, `NotDisputable`, `NotInherited` | 확인 못 함: 법리 규칙이거나 근거 조문 미대조 |

## 새 vat26 평가 술어와 판결문 (할 일 4)

대장의 판결 문장을 날짜·계약·개시 표현으로 검색해 읽었다. 판결문 원문 전체를 통독한 것은 아니다. 검색에 걸린 문장 가운데 개시 시점을 다투거나 `unknownStartBefore1999`·`unknownStartFrom2002`처럼 평가한 것은 없었다. 여섯 사건의 증명은 어느 것도 두 평가 술어를 전제로 쓰지 않는다.

| 사건 | 대장 문장의 시점 | 지금 증명 |
|---|---|---|
| 85누998 | 대가 지급 1983. 9. 23. 개시일 문장 없음 | 공급일 전제 |
| 89누4123 | 날짜 문장 못 찾음 | `StartedBefore1999`를 가정절에 둔 부분 증명 |
| 89누5201 | 1982. 12. 1.부터 | 개시일 전제 |
| 95누9877 | 1989. 5. 1.부터 | 개시일 전제 |
| 98두1192 | 1990년 말경부터, 1991년 1기~1994년 2기 과세 | 공급일·개시일 전제 |
| 2001두9370 | 날짜 문장 못 찾음 | `¬ StartedFrom2002`를 가정절에 둔 부분 증명 |

2001두9370은 98두1192를 환송판결로 둔 같은 사건의 재상고심이다(대장 문장 s3). 98두1192의 개시 시점을 가져올 수 있는지는 사람이 정할 일이다.

## 하지 않은 것

- 위 "확인 못 함"의 조문 대조. 부가가치세법 시행령은 2002년 뒤 §29~§38, 2013년 뒤 §34·36·42·45·46의 diff를 기계로 뽑았다(§35·37·40은 2013년 뒤 미대조).
- diff 출력은 개정 하나·조문 하나에 앞 8줄만 보였고, 출력도 일부만 읽었다. 그래서 위 "맞음"(특히 `FuneralExempt`, `WasteExempt`, cit41의 `.selfMade`·`.exchange`·`.deferredRent`)은 전문 대조보다 약하다.
- 전체 `lake build`.

## 사람이 정할 것

- 2001두9370의 개시 시점(위 4).
- cit41·vat26의 새 예외는 지금 `World`에 그 사실 필드가 없다. 필드를 더할지, 규칙에 끝 날짜를 두어 그 뒤는 증명되지 않게 할지.

## 반례

아래를 `lake env lean`으로 컴파일했다. vat26은 `fdf9880d`의 규칙을 import했다. cit41·gift38은 작업 트리 규칙을 import해 한 번, `8021552d`의 `Rules.lean` 두 파일 본문을 붙인 임시 파일로 c1~c4·g1·g2를 한 번 더 컴파일해 둘 다 exit 0이었다.

```lean
import VerifiedJudgeKr.VAT.Exempt.Rules
import VerifiedJudgeKr.CIT.AssetCost.Rules
import VerifiedJudgeKr.Gift.CapitalDeal.Rules

section VAT
open VJK.VAT.Exempt

/-- 2012. 3. 1. 의원의 쌍꺼풀수술(치료 목적 아님). 2011. 7. 1.부터 과세. -/
def cosmetic : World := { medicalSupplier := some true, hazardousWithoutExpert := True, supplyDate := some 20120301 }
theorem v1 : Exempt cosmetic := Or.inl (by
  simp [MainExempt, MedicalExempt, QualifiedSupplier, MedicalAct, cosmetic])

/-- 2012. 3. 1. 등록된 자동차운전학원의 교습. 2011. 7. 1.부터 과세. -/
def driving : World := { activity := .teaching, facilityLawApproval := some true, supplyDate := some 20120301 }
theorem v2 : Exempt driving := Or.inl (by simp [MainExempt, EducationExempt, driving])

/-- 2005. 3. 1. 고속철도 여객운송. 2004. 1. 1.부터 과세. -/
def ktx : World := { activity := .passengerTransport, supplyDate := some 20050301 }
theorem v3 : Exempt ktx := Or.inl (by simp [MainExempt, TransportExempt, CarFerry, ktx])

/-- 2008. 3. 1. 국가가 자기 명의·계산으로 골프장을 운영(입장). 2007. 1. 1.부터 과세. -/
def stateGolf : World := { activity := .admission, account := some .state, supplyDate := some 20080301 }
theorem v4 : Exempt stateGolf := Or.inl (by simp [MainExempt, GovernmentSupply, stateGolf])
end VAT

section CIT
open VJK.CIT.AssetCost

/-- 2020. 3. 1. 적격 요건을 갖춘 채무의 출자전환으로 받은 주식. 법령은 채권의 장부가액. -/
def swap : World := { World.base with acqDate := some 20200301, era := some .r2010, method := .debtSwap, qualified := true, officeBasis := some .marketValue }
theorem c1 : OfficeRight swap := ⟨by simp [RentSettled, swap], .marketValue, rfl, rfl⟩

/-- 2022. 3. 1. 공익법인이 특수관계 없는 자에게 기부받은 자산. 법령은 기부자의 장부가액. -/
def gift : World := { World.base with acqDate := some 20220301, era := some .r2010, method := .gift, officeBasis := some .marketValue }
theorem c2 : OfficeRight gift := ⟨by simp [RentSettled, gift], .marketValue, rfl, rfl⟩
/-- 2023. 3. 1. 외국자회사 인수 주식(수입배당금액 요건 충족). 법령은 매입가액에서 배당액 등을 뺀 금액. -/
def sub : World := { World.base with acqDate := some 20230301, era := some .r2010, method := .purchase, officeBasis := some .price }
theorem c3 : OfficeRight sub := ⟨by simp [RentSettled, sub], .price, rfl, rfl⟩

/-- 2016. 3. 1. 정부에서 무상 할당받은 온실가스 배출권. 법령은 0원. -/
def permit : World := { World.base with acqDate := some 20160301, era := some .r2010, method := .other, officeBasis := some .marketValue }
theorem c4 : OfficeRight permit := ⟨by simp [RentSettled, permit], .marketValue, rfl, rfl⟩
end CIT

section Gift
open VJK.Gift.CapitalDeal

/-- 2014. 3. 1. 지배주주와 친족이 지배하는 흑자 법인(결손 없음)에 대한 무상 증여. 2014. 1. 1.부터 특정법인. -/
def family : World := { basis := some .specificCorp, giftDate := some 20140301, carriedLoss := some false, yearLoss := false }
theorem g1 : ¬ SpecificLossCorp family := by
  simp [SpecificLossCorp, LossCorp, family]

/-- 같은 증여. 증여일까지 손익이 흑자여도 특정법인이므로 과세가 막히지 않아야 한다. -/
def family2 : World := { family with lossUntilGift := some false }
theorem g2 : ¬ LossCorpOk family2 := by
  simp [LossCorpOk, family2, family]
end Gift

#print axioms g1
#print axioms g2
#print axioms v1
#print axioms v2
#print axioms v3
#print axioms v4
#print axioms c1
#print axioms c2
#print axioms c3
#print axioms c4
```

출력:

```
'g1' depends on axioms: [propext, Quot.sound]
'g2' depends on axioms: [propext]
'v1' depends on axioms: [propext]
'v2' depends on axioms: [propext]
'v3' depends on axioms: [propext]
'v4' depends on axioms: [propext]
'c1' depends on axioms: [propext]
'c2' depends on axioms: [propext]
'c3' depends on axioms: [propext]
'c4' depends on axioms: [propext]
exit=0
```
