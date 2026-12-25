# vat26·cit41·gift38·ntc9: 마지막 시기 경계 뒤의 개정 점검 (2026-12-25)

읽기만 했고 규칙·대장·사건 파일은 고치지 않았다. 규칙 판은 vat26 = `fdf9880d`, cit41·gift38 = `8021552d`, ntc9 = `d673e601`. 시작 지시의 `d7911d5e`는 이미 병합돼 있었다. 법령은 legalize-kr.

## 결론

- **틀림 7묶음**: vat26 4(여객운송, 의료보건, 교육, 국가 공급), cit41 1(취득가액 `basis`, 네 사실 유형), gift38 2(특정법인의 결손 요건 두 술어). 반례 11건이 컴파일된다.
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

영향 확인 방법: 영역의 사건 파일에서 결론 정리를 모두 grep했다.

- vat26: 사건번호가 20xx인 사건 가운데 면세를 긍정하는 정리는 2001두10011, 2007두15926(시설대여), 2012두28636(식료품) 셋이다. 뒤의 둘은 틀림 술어를 쓰지 않는다. 사건번호가 19xx인 사건은 사실이 가장 이른 시행일(2004. 1. 1.)보다 앞선다.
- cit41: `OfficeRight`·`OfficeWrong` 정리 7건의 방법은 `.deferredRent`, `.exchange`, `.selfMade`, `.mergedAsset`, `.contributionShare`뿐이다. 틀림인 네 방법(`.purchase`, `.gift`, `.debtSwap`, `.other`)을 쓰는 증명은 없다.
- gift38: `¬ Lawful` 증명 가운데 `lossCorp` 필드를 쓰는 것이 없다(`calcOk`, `gain`, `decree` 등 다른 요건을 쓴다). `SpecificLossCorp` 정리는 2008두6813-1 하나다.

## 규칙별 판정

"확인 못 함"의 "미대조"는 원문이 없는 것이 아니라 못 본 것이고, "법리"는 판례 법리라 대조할 조문 판을 잡지 않은 것이다.

### vat26

| 규칙 | 근거 조문 | 마지막 시기 경계 | 판정 | 뒤 개정 / 이유 |
|---|---|---|---|---|
| `TransportExempt` | 법 §12①6·영 §31 | 없음 | 틀림 | 18175: 고속철도 제외 (위 표) |
| `CarFerry` | 영 §31 | 없음 | 틀림 | `TransportExempt`의 유일한 제외라 고속철도가 빠진다 |
| `CoreFinance` | 법 §12①10·영 §33 | 2002. 1. 1. | 확인 못 함 | §33·§40 개정 내용 미대조 |
| `AdmissionService` | 법 §12①15 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `Incidental` | 법 §12③·영 §3 | 없음 | 확인 못 함 | 미대조 |
| `LotterySupply` | 법 §12①8 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `OccasionalService` | 영 §35 1호(타) | 1991. 1. 1. | 맞음 | 17460의 재도입은 `PerformancePayService`가 받는다 |
| `PerformancePayService` | 영 §35 1호(타)→(파) | 2002. 1. 1. | 확인 못 함 | 2013년 뒤 타인 사용 문구의 시행일 미대조 |
| `PersonalService` | 영 §35 | 없음(하위 규칙에만) | 확인 못 함 | 학술연구용역 범위 미대조 |
| `MedicalAct` | 영 §29 | 없음 | 틀림 | 22578: 미용 성형 제외를 담지 않는다 |
| `QualifiedSupplier` | 영 §29·법리 | 없음 | 맞음 | 자격 요건 변경은 §29 diff 앞부분에서 못 봄 |
| `MedicalExempt` | 영 §29 1·2호 | 없음 | 틀림 | 22578 (위 표) |
| `FuneralExempt` | 영 §29 | 없음 | 맞음 | 2012년까지 diff 앞부분에서 장의 변경 못 봄 |
| `WasteExempt` | 영 §29 11호 | 없음 | 맞음 | 20478 용어 변경(의료폐기물)만 봄 |
| `EducationExempt` | 법 §12①5·영 §30 | 없음 | 틀림 | 22578 (위 표) |
| `LeaseFinance` | 영 §33①11 | 없음 | 확인 못 함 | 미대조 |
| `GovernmentSupply` | 법 §12①17·영 §38 | 없음 | 틀림 | 18175, 19330, 22932 (위 표) |
| `AgentBodyExempt` | 조특법 §106①6·영 §106⑧ | 2006. 7. 1. | 확인 못 함 | 2007년 뒤 §106 개정의 제외 업종 미대조 |
| `PrimaryOnly` | 영 §28 | 없음 | 확인 못 함 | §28·§34 미대조, 별표 본문 없음 |
| `FoodExempt` | 법 §12①1·영 §28 | 없음 | 확인 못 함 | 위와 같음 |
| `BookExempt` | 법 §12①7 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `PublicOrgExempt` | 법 §12①16·영 §37 | 없음 | 확인 못 함 | 19330 학술연구단체 추가는 규칙에 없음. 2015년 뒤 §45 미대조 |
| `ListedGovAgent` | 구 영 §38 | 없음 | 확인 못 함 | 12568(1989) 목록 변경. 인삼 관련 법률 미열람. 틀림 가능성 |
| `PublicPhoneExempt` | 법 §12①8 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `BrinedFoodExempt` | 시행규칙 별표 1 구분 12 | 없음 | 확인 못 함 | 별표 본문 없음 |
| `QuasiLoanInterestExempt` | 영 §33①·② | 없음 | 확인 못 함 | 미대조 |
| `TechServiceExempt` | 영 §35 2호(다) | 1999. 1. 1. | 맞음 | 경계가 삭제(15973) 자체 |
| `ForeignTechExempt` | 영 §35 2호(다) | 1999. 1. 1. | 맞음 | 같음 |
| `IndividualTechService` | 영 §35 1호(다)·2호(다) | 1999. 1. 1. | 맞음 | 같음 |
| `QualifiedTechBusiness` | 영 §35 2호(다) | 1999. 1. 1. | 맞음 | 같음 |
| `ReturnBenefit` | 법 §12①18·법리 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `GratisToStateExempt` | 법 §12①18 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `LandExempt` | 법 §12① | 없음 | 확인 못 함 | 법률 판 미대조 |
| `HousingExempt` | 법 §12①·영 §34 | 없음 | 확인 못 함 | 미대조 |
| `BroadcastExempt` | 법 §12①7 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `DonatedImportExempt` | 법 §12②5 | 없음 | 확인 못 함 | 법률 판 미대조 |
| `StartedBefore1999` | 15973 부칙 §4 | 1999. 1. 1. | 맞음 | 부칙의 개시 기준 |
| `StartedFrom2002` | 17460 부칙 §3④ | 2002. 1. 1. | 맞음 | 부칙의 개시 기준 |
| `MainExempt` | 위 면세 규칙의 합 | - | 틀림 | 틀림인 규칙을 물려받음 |
| `IncidentalExempt` | 법 §12③ | 없음 | 확인 못 함 | 부수성 미대조 |
| `Exempt` | `MainExempt ∨ IncidentalExempt` | - | 틀림 | 물려받음 |

### cit41

| 규칙 | 근거 조문 | 마지막 시기 경계 | 판정 | 뒤 개정 / 이유 |
|---|---|---|---|---|
| `eraOfDate` | 법 §41, 영 §72 / 구 법 §17, 구 영 §37 | 2010. 7. 1. | 맞음 | 시기 구분 함수 |
| `basis .purchase` | 법 §41① 1·1의2, 영 §72② 1·1의2 | 2010. 7. 1. | 틀림 | 19193·33265 |
| `basis .selfMade` | 법 §41① 2, 영 §72② 2 | 2010. 7. 1. | 맞음 | 출력한 diff에서 측정치 변경 못 봄 |
| `basis .gift` | 영 §72② 5의3·7 | 2010. 7. 1. | 틀림 | 31443 |
| `basis .debtSwap` | 영 §72② 4의2 | 2010. 7. 1. | 틀림 | 29529 |
| `basis .other` | 영 §72② 6·7호 | 2010. 7. 1. | 틀림 | 26068·34266 |
| `basis .exchange` | 영 §72② | 2010. 7. 1. | 맞음 | 위와 같음 |
| `basis .deferredRent` | 법리 | 2010. 7. 1. | 맞음 | 조문 측정치가 아님 |
| `basis .contributedAsset` | 영 §72② 3 | 2010. 7. 1. | 확인 못 함 | 29529 변경 줄 일부 미대조 |
| `basis .mergedAsset` | 영 §72② 3 | 2002. 1. 1.·2010. 7. 1. | 확인 못 함 | 위와 같음 |
| `basis .mergerShare` | 영 §72② 5 | 2010. 7. 1. | 확인 못 함 | 위와 같음 |
| `basis .contributionShare` | 영 §72② | 2014~2015 | 확인 못 함 | 위와 같음 |
| `OfficeRight` | `basis`에 기댐 | 2010. 7. 1. | 틀림 | c1~c4 |
| `OfficeWrong` | `basis`에 기댐 | 2010. 7. 1. | 틀림 | c5 |
| `RentSettled` | 법리 | 없음 | 확인 못 함 | 법리 |
| `InterestIncluded` | 영 §72③1(지금 ④1) | 없음 | 확인 못 함 | 미대조 |
| `GoodwillAcquired` | 법리 | 없음 | 확인 못 함 | 법리 |
| `LossRealized` | 법리 | 없음 | 확인 못 함 | 법리 |
| `RevaluationIgnored` | 법 §42① 단서 | 없음 | 확인 못 함 | 미대조 |
| `ClosingIsPresumptive` | 영 §89·법리 | 없음 | 확인 못 함 | 미대조 |
| `SurtaxInterestIncluded` | 구 법 특별부가세·법리 | 없음 | 확인 못 함 | 미대조 |
| `SupplementaryAllowed` | 영 §89② 2호 | 없음 | 확인 못 함 | 미대조 |
| `NotOverSupplementary` | 영 §89② | 없음 | 확인 못 함 | 미대조 |

### gift38

| 규칙 | 근거 조문 | 마지막 시기 경계 | 판정 | 뒤 개정 / 이유 |
|---|---|---|---|---|
| `CalcOk` | 구 법 §41·법리 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `GainExists` | 구 법 §41·§42, §39, 영 §31의2 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `BeforeValueOk` | 구 영 §29②1 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `GainPerShare` | 구 영 §31⑤ | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `posPart` | 법리(zero_floor) | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `RawDiff` | 법리 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `NegativePartExcluded` | 법리 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `LossCorp` | 구 법 §41·영 §31① | 2003. 1. 1. | 틀림 | 12168: 지배법인은 결손 불요 |
| `LossCorpOk` | 구 법 §41 | 없음 | 틀림 | 12168 (g2) |
| `SpecificLossCorp` | 구 법 §41 | 2003. 1. 1. | 틀림 | 12168 (g1) |
| `MergerThresholdOk` | 법 §38·영 §28③2 | 2000. 1. 1. | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ServiceValuationOk` | 구 법 §42①2·영 §31의9②1 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ExchangeFormOk` | §35·§39·§42①3 법리 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ReorgFormOk` | 구 법 §42①3 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ServiceNotLoan` | 구 법 §42①2 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `NotExemptOffering` | 법 §39 괄호 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ListingOriginOk` | 법 §41의3①⑥·§41의5 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ListingNewShare` | 법 §41의3⑥, 6780 부칙 §6 | 2004. 1. 1. | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `CauseOk` | 구 법 §42③ | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `UnderwriterRoute` | 법 §40① 나목 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ConvertibleRouteOk` | 법 §40① 나목 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `GeneralClauseOk` | 법 §2③·§4①6 | 2016. 1. 1. | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `LoanClaimOk` | 법 §45의5 | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `VoidDecree` | 영 §31⑥ | 영 번호 18177·25195 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `DecreeOk` | 영 §31⑥ | 영 번호 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `DeemedDecreeOk` | 법 §45의5·영 §34의4 | 2016. 2. 5. | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `ValueIncreaseOk` | 구 법 §42④ | 없음 | 확인 못 함 | 2015. 12. 15. 개편 뒤 조문별 미대조 |
| `Lawful` | 위 요건의 곱 | - | 틀림 | `LossCorpOk`를 물려받음 |

### ntc9

| 규칙 | 근거 조문 | 마지막 시기 경계 | 판정 | 뒤 개정 / 이유 |
|---|---|---|---|---|
| `coreItems` | 국세징수법 §9①·현행 §6① | 없음 | 맞음 | 현행 §6①의 여섯 사항이 같음 |
| `Required.core` | 같음 | 없음(`BasisOmissible` 예외) | 맞음 | 같음 |
| `Required.incomeBase` | 구 소득세법 §128·영 §183①, 영 §177 | 1996. 1. 1.(주석) | 확인 못 함 | 미대조 |
| `Required.statement` | 상속세법 §25의2·§34의7, 영 §19①·§42① | 1997. 1. 1. | 확인 못 함 | 미대조 |
| `Required.localBase` | 지방세법 §1①5 | 2010. 12. 31.(주석. 코드에는 없음) | 확인 못 함 | 지방세징수법 계열 미대조 |
| `Required.heirs` | 법리 | 없음 | 확인 못 함 | 법리 |
| `Required.heirsIncome` | 소득세법 영 §183③, §149②·§177③ | 1996. 1. 1.(주석) | 확인 못 함 | 미대조 |
| `Required.separate` | 법리 | 없음 | 확인 못 함 | 법리 |
| `Required.separatePenalties` | 법리 | 없음 | 확인 못 함 | 법리 |
| `Required.separateSurtax` | 법리 | 없음 | 확인 못 함 | 법리 |
| `Required.aggregation` | 소득세법 영 §183④, §149③ | 1996. 1. 1.(주석) | 확인 못 함 | 미대조 |
| `OldInheritance` | 상속세법 영 §19·§42 | 1983. 1. 1.~1997. 1. 1. | 확인 못 함 | 미대조 |
| `BasisOmissible` | 지방세법 영 §8 2호 단서, 지방세기본법 영 | 2011. 1. 1. | 확인 못 함 | 지방세징수법 영 미대조 |
| `Omitted` | `Required`에 기댐 | - | 확인 못 함 | 하위 규칙 미확인 |
| `Stated` | 국세징수법 §9·구 상속세법 | - | 확인 못 함 | 증여 계산명세 부분 미대조 |
| `Qualifies` | 법리 | 없음 | 확인 못 함 | 법리 |
| `PriorCured` | 법리 | 없음 | 확인 못 함 | 법리 |
| `NotInPrior` | 법리 | 없음 | 확인 못 함 | 법리 |
| `Defective` | `Required`에 기댐 | - | 확인 못 함 | 하위 규칙 미확인 |
| `VoidableOnly` | 법리 | 없음 | 확인 못 함 | 법리 |
| `OmissionNotVoid` | 법리 | 없음 | 확인 못 함 | 법리 |
| `EffectiveToAll` | 상속세법 §25의2·영 §19② | 1997. 1. 1. | 확인 못 함 | 미대조 |
| `BasisByTotals` | 법리 | 없음 | 확인 못 함 | 법리 |
| `PerPersonSpecified` | 법리 | 없음 | 확인 못 함 | 법리 |
| `NotDisputable` | 법리(부과제척기간) | 없음 | 확인 못 함 | 법리 |
| `NotInherited` | 법리 | 없음 | 확인 못 함 | 법리 |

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

아래를 `lake env lean`으로 컴파일했다. vat26은 `fdf9880d`의 규칙을 import했다. cit41·gift38은 작업 트리 규칙을 import해 한 번, `8021552d`의 `Rules.lean` 두 파일 본문을 붙인 임시 파일로 c1~c5·g1·g2를 한 번 더 컴파일해 둘 다 exit 0이었다.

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

/-- c1과 같은 사실. 법령대로 장부가액을 쓴 처분을 틀렸다고 증명한다. -/
def swapRight : World := { swap with officeBasis := some .priorBook }
theorem c5 : OfficeWrong swapRight := ⟨by simp [RentSettled, swapRight, swap], .priorBook, .marketValue, rfl, rfl, by decide⟩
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
#print axioms c5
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
'c5' depends on axioms: [propext]
exit=0
```

## 고친 결과

`89d7181c`를 병합한 뒤 고쳤다. 위 판정 표와 반례는 고치기 전의 기록이다. 영역마다 `lake build …Cases`가 통과했고 내려간 증명은 없다.

| 규칙 | 판정 | 경계 | 근거 조문·부칙 | 고친 방법 |
|---|---|---|---|---|
| gift38 `SpecificLossCorp` | 고침 | 2014. 1. 1. 증여분 | 법률 제12168호 구 §41①, 부칙 제2조 | 평가 술어 `dominatedCorp`(지배 영리법인). 결손 또는 2014년 뒤의 지배법인 |
| gift38 `LossCorpOk` | 고침 | 같음 | 같음 | "증여일까지 흑자"로 위법이 되려면 2014년 전 증여가 아닌 지배법인이어야 막히지 않는다 |
| vat26 `TransportExempt`(`CarFerry` 포함) | 고침 | 2004. 1. 1. | 영 §31, 제18175호 부칙 제1조·제2조 | 활동 `.highSpeedRail`. 2004년 전 공급만 면세 |
| vat26 `MedicalExempt`(`MedicalAct` 포함) | 고침 | 2011. 7. 1. | 영 §29 1호, 제22578호 부칙 제1조 단서·제4조 | 활동 `.cosmeticSurgery` |
| vat26 `EducationExempt` | 고침 | 2011. 7. 1. | 영 §30, 같은 부칙 | 활동 `.danceOrDrivingSchool` |
| vat26 `GovernmentSupply` | 일부 고침 | 2004. 1. 1.(고속철도)·2005. 1. 1.(소포)·2007. 1. 1.(제3호) | 영 §38, 제18175호 부칙 제1조, 제19330호 부칙 제1조 | 업종별 상한. 제3호는 단서 예외를 `stateException`에 맡김 |
| `GovernmentSupply`의 의료보건용역 제외(22932, 2011) | 안 고침 | - | 영 §38 4호 | 부칙과 동물 진료 범위를 읽지 않았다 |
| cit41 `basis` 채무 출자전환 | 고침 | 2019. 1. 1. 이후 개시 사업연도 | 영 §72② 4의2, 제29529호 부칙 제2조 | 방법 `.qualifiedDebtSwap` |
| cit41 `basis` 공익법인 기부자산 | 고침 | 2021. 1. 1. 이후 개시 사업연도 | 영 §72② 5의3, 제31443호 부칙 제2조 | 방법 `.publicInterestDonation` |
| cit41 `basis` 외국자회사 주식 | 고침(상한) | 2023. 1. 1. | 법 §41① 1의2(19193), 영 §72② 1의2(33265). 영의 개별 적용례 미확인 | 방법 `.foreignSubsidiaryShare` |
| cit41 `basis` 무상할당 배출권 | 고침(상한) | 2015. 1. 1. | 영 §72② 6호(26068). 적용례 미확인 | 방법 `.emissionPermit` |

`OfficeRight`·`OfficeWrong`은 `basis`를 따른다. 새 측정치는 옮기지 않았고, 개정 뒤에는 옳다고도 틀리다고도 증명되지 않는다.

**한계**: vat26과 cit41의 새 사실은 새 활동·방법 값으로 적어야 적용된다. 대장에서 일반 값(`.teaching`, `.gift` 등)으로 적으면 종전 결론이 그대로 선다. 위 반례 파일의 v1~v4·c1~c5가 지금도 컴파일되는 것이 그 때문이다. g1·g2는 컴파일되지 않는다. 공급일이 없는 vat26 사건은 `undatedBefore`에 맡긴다. `ListedGovAgent`는 "확인 못 함"이라 고치지 않았다.

대장에서는 증명 세 곳의 증명문만 바꿨다(2008두6813, 2001두10011, 84누391: `Or.inl`). 전제와 날짜는 넣지 않았다. 증명 수는 전후가 같다.

| 영역·묶음 | 증명 | 부분 | 미증명 |
|---|---|---|---|
| gift38 calibration / validation | 13 / 22 | - | 9 / 36 |
| vat26 calibration / validation / holdout | 15 / 3 / 21 | 8 / - / 22 | 21 / 5 / 34 |
| cit41 calibration / validation | 5 / 6 | 6 / 1 | 12 / 8 |

### 고친 뒤 재현

```lean
import VerifiedJudgeKr.VAT.Exempt.Rules
import VerifiedJudgeKr.CIT.AssetCost.Rules
import VerifiedJudgeKr.Gift.CapitalDeal.Rules

section VAT
open VJK.VAT.Exempt
def cosmetic : World := { activity := .cosmeticSurgery, medicalSupplier := some true, hazardousWithoutExpert := True, supplyDate := some 20120301 }
theorem v1 : ¬ Exempt cosmetic := by
  simp [Exempt, MainExempt, IncidentalExempt, Incidental, cosmetic, DonatedImportExempt, BroadcastExempt, QualifiedTechBusiness, IndividualTechService, HousingExempt, LandExempt, GratisToStateExempt, ForeignTechExempt, TechServiceExempt, QuasiLoanInterestExempt, BrinedFoodExempt, PublicPhoneExempt, ListedGovAgent, PublicOrgExempt, BookExempt, FoodExempt, FuneralExempt, AgentBodyExempt, GovernmentSupply, LeaseFinance, EducationExempt, MedicalExempt, PersonalService, OccasionalService, PerformancePayService, LotterySupply, TransportExempt, CoreFinance, WasteExempt, SuppliedBefore]
def driving : World := { activity := .danceOrDrivingSchool, facilityLawApproval := some true, supplyDate := some 20120301 }
theorem v2 : ¬ EducationExempt driving := by simp [EducationExempt, SuppliedBefore, driving]
def ktx : World := { activity := .highSpeedRail, supplyDate := some 20050301 }
theorem v3 : ¬ TransportExempt ktx := by simp [TransportExempt, SuppliedBefore, ktx]
def stateGolf : World := { activity := .sportsFacilityOperation, account := some .state, supplyDate := some 20080301, stateException := False }
theorem v4 : ¬ GovernmentSupply stateGolf := by simp [GovernmentSupply, SuppliedBefore, stateGolf]
/- 공급일이 없으면 평가에 따라 갈려 어느 쪽도 사실만으로는 서지 않는다. -/
theorem u1 : TransportExempt { ktx with supplyDate := none, undatedBefore := fun _ => True } := by simp [TransportExempt, SuppliedBefore, ktx]
theorem u2 : ¬ TransportExempt { ktx with supplyDate := none, undatedBefore := fun _ => False } := by simp [TransportExempt, SuppliedBefore, ktx]
end VAT

section CIT
open VJK.CIT.AssetCost
def swap : World := { World.base with acqDate := some 20200301, era := some .r2010, method := .qualifiedDebtSwap, officeBasis := some .marketValue }
def gift : World := { swap with acqDate := some 20220301, method := .publicInterestDonation }
def sub : World := { swap with acqDate := some 20230301, method := .foreignSubsidiaryShare, officeBasis := some .price }
def permit : World := { swap with acqDate := some 20160301, method := .emissionPermit }
/- 개정 뒤: 정해지지 않은 측정치에 따라 옳음도 틀림도 갈린다. -/
theorem c1 : OfficeRight { swap with undeterminedMeasure := .marketValue } ∧ OfficeWrong { swap with undeterminedMeasure := .priorBook } := by
  refine ⟨⟨by simp [RentSettled, swap], .marketValue, rfl, by decide⟩, ⟨by simp [RentSettled, swap], .marketValue, .priorBook, rfl, by decide, by decide⟩⟩
theorem c2 : OfficeRight { gift with undeterminedMeasure := .marketValue } ∧ OfficeWrong { gift with undeterminedMeasure := .priorBook } := by
  refine ⟨⟨by simp [RentSettled, gift, swap], .marketValue, rfl, by decide⟩, ⟨by simp [RentSettled, gift, swap], .marketValue, .priorBook, rfl, by decide, by decide⟩⟩
theorem c3 : OfficeRight { sub with undeterminedMeasure := .price } ∧ OfficeWrong { sub with undeterminedMeasure := .priorBook } := by
  refine ⟨⟨by simp [RentSettled, sub, swap], .price, rfl, by decide⟩, ⟨by simp [RentSettled, sub, swap], .price, .priorBook, rfl, by decide, by decide⟩⟩
theorem c4 : OfficeRight { permit with undeterminedMeasure := .marketValue } ∧ OfficeWrong { permit with undeterminedMeasure := .priorBook } := by
  refine ⟨⟨by simp [RentSettled, permit, swap], .marketValue, rfl, by decide⟩, ⟨by simp [RentSettled, permit, swap], .marketValue, .priorBook, rfl, by decide, by decide⟩⟩
/- 개정 전 취득은 종전 결론. -/
theorem c0 : OfficeRight { swap with acqDate := some 20180301 } :=
  ⟨by simp [RentSettled, swap], .marketValue, rfl, by decide⟩
end CIT

section Gift
open VJK.Gift.CapitalDeal
def family : World := { basis := some .specificCorp, giftDate := some 20140301, carriedLoss := some false, yearLoss := false, lossUntilGift := some false }
theorem g1 : SpecificLossCorp { family with dominatedCorp := True } ∧ ¬ SpecificLossCorp { family with dominatedCorp := False } := by
  simp [SpecificLossCorp, LossCorp, family]
theorem g2 : LossCorpOk { family with dominatedCorp := True } ∧ ¬ LossCorpOk { family with dominatedCorp := False } := by
  simp [LossCorpOk, family]
end Gift

#print axioms v1
#print axioms v2
#print axioms v3
#print axioms v4
#print axioms u1
#print axioms u2
#print axioms c0
#print axioms c1
#print axioms c2
#print axioms c3
#print axioms c4
#print axioms g1
#print axioms g2
```

`lake env lean` exit 0:

```
'v1' depends on axioms: [propext, Quot.sound]
'v2' depends on axioms: [propext, Quot.sound]
'v3' depends on axioms: [propext, Quot.sound]
'v4' depends on axioms: [propext, Quot.sound]
'u1' depends on axioms: [propext, Quot.sound]
'u2' depends on axioms: [propext, Quot.sound]
'c0' depends on axioms: [propext, Quot.sound]
'c1' depends on axioms: [propext, Quot.sound]
'c2' depends on axioms: [propext, Quot.sound]
'c3' depends on axioms: [propext, Quot.sound]
'c4' depends on axioms: [propext, Quot.sound]
'g1' depends on axioms: [propext, Quot.sound]
'g2' depends on axioms: [propext, Quot.sound]
```
