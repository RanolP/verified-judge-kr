# vat3·vat17·vat21·vat29·vat6: 규칙이 아는 마지막 경계 뒤의 개정

2026-12-25. 대상 규칙은 통합본 `d7911d5e914142044544bcf21313774d6f8ef689`의 `VerifiedJudgeKr/VAT/{Taxpayer,InputTax,ZeroRate,TaxBase,Supply}/Rules.lean`이다.
조문은 legalize-kr의 `부가가치세법`(법률·시행령·시행규칙), `국세기본법`(법률·시행령), `법인세법 시행령`을 판별로 뽑아 대조했다. 규칙·대장·증명은 바꾸지 않았다.

## 결과

- **틀림: 개정·요건 단위 23건**(아래 표), 규칙별 판정 표에서는 21행. 23건 모두 반례를 컴파일했다(맨 아래 파일, `lake env lean` 종료 코드 0, `example` 24개).
- **틀림에 걸리는 지금의 증명은 찾지 못했다.** 각 틀림 구간에 드는 사건이 없다.
- 통합본에는 vat6 경매·수용 시기 조건 커밋(`ed28336d`)이 **들어 있지 않다**(`35027b40`·`ff79506c`도 조상이 아니다).

## 틀림

"적용"은 개정 조문의 시행일이나 부칙 적용례다. "잘못 증명"은 그 구간의 사실을 넣었을 때 규칙이 내는 결론이다.

| # | 규칙 | 바뀐 조문(legalize-kr) | 적용 | 잘못 증명 | 걸리는 증명 |
|---|---|---|---|---|---|
| V3-1 | vat3 `Supplies.trust2018` | 법 §10⑧2호, 16845호 (지정개발자 정비사업 처분은 수탁자 공급) | 2020-01-01 이후 수탁자 명의 매매 (부칙 3조) | 위탁자 `Supplies` | 없음 |
| V3-2 | vat3 `DeemedCorporation` (`SeparateEntity`) | 국세기본법 §13①, 8830호 ("수익을 구성원에게 분배하지 아니하는" 추가) | 2008-01-01 | 분배 여부를 묻지 않고 법인으로 봄 → 단체 명의 공급의 `¬ Supplies` 길이 열림. 규칙 주석은 이 요건을 옮기지 않았다고 적음 | 없음 (2003두5754는 2008 전) |
| V17-1 | `PreRegistration` | 구 영 §60⑨, 24359호 → 법 §39①8 (과세기간 종료 후 20일 내 신청이면 기산일까지) | 2013-02-15 이후 공급 | `Barred` | 없음 (2002두5146은 2002 전) |
| V17-2 | `WrongPeriod`, `ProvisoExcused`, `Excused` | 영 §75 3·5호, 26983호 (확정신고기한까지 발급) | 2016-01-01 이후 개시 과세기간 공급분 | `Barred ∧ ¬ ProvisoExcused ∧ ¬ Excused` | 없음 |
| V17-3 | `WrongPeriod` | 영 §75 8호, 29535호 (6개월 내 선발급); 7호, 32419호 (확정신고기한 뒤 1년). 7·8호는 수정신고·경정 요건이 있음 | 8호 2019-02-12, 7호 2022-02-15 이후 공급 | `Barred` | 없음 |
| V17-4 | `FalseSupplier` | 영 §75 9호, 29535호 (위탁매매·대리 실질을 잘못 쓴 계약·발급, 신고·납부 시 공제) | 2019-02-12 이후 공급 | `Barred` | 없음 |
| V17-5 | `NoInvoice` | 영 §75 3·7호 (위와 같음) | 2016-01-01~ | 과세기간 안에 못 받았으면 `Barred` | 없음 |
| V21-1 | `LocalCreditSupply` | 시행규칙 §9의2, 193호 (과세기간 종료 후 20일 내 개설), 442호부터 25일 (§21) | 2001-04-03 이후 공급 (부칙 ②) | 기한 안 사후 개설인데 `¬ LocalCreditSupply` | 없음 (2016두49679는 `absent`) |
| V21-2 | `DirectProcessing`/`ProcessingService` | 구 영 §26①2 단서, 17041호 → 영 §33②3 단서 (부가가치세를 별도로 적은 세금계산서를 발급하면 제외) | 2001-01-01 이후 교부분 (부칙 ⑦) | `ZeroRated` | 없음 (88누2182는 `¬`, 2001 전) |
| V21-3 | `ForeignEarning` | 영 §33② 상호주의 요건(전문서비스업 등), 26983호 | 2016-07-01 이후 계약분 (부칙 3조) | `ZeroRated` | 없음 |
| V21-4 | `ExportSupply` | 구 영 §24①2라 → 영 §31①5 (국외 수탁가공용 원료의 무상 반출 뒤 가공재화 양도는 수출) | 2012-02-02 이후 신고·결정분 (23595호 부칙 4조) | `¬ ExportSupply` | 없음 (99두9247은 그 전) |
| V29-1 | `MethodAllowed` 토지·건물 | 구 영 §48의2④ 단서, 13199호 (감정가액이 있으면 그에 비례) → 영 §64① | 1991-01-01 이후 개시 과세기간 | 감정가액이 있어도 기준시가 안분 허용 | 없음 (89누169는 그 전) |
| V29-2 | `MethodAllowed` 토지·건물 | 법 §29⑨2호, 16101호 (구분 가액이 안분액과 30% 이상 차이) | 2019-01-01 이후 공급 | `¬ MethodAllowed`(안분). 규칙 주석에 미반영이라고 적음 | 없음 |
| V29-3 | `TipExcluded` | 구 영 §48 (11522호) → 영 §61④: 음식·숙박·개인서비스 용역의 봉사료만 | 1984-10-05부터 지금까지 | 업종과 무관하게 `¬ Included` | 없음 (91누8104는 증명 없음) |
| V6-1 | `TransferCause .auction` | 영 §14③(19330·20626호) → §18③1·2 | 2006-02-09, 2008-02-22 | `Supplied`. `35027b40`에는 고쳐져 있음 | 없음 (경매 사건은 모두 2006 전) |
| V6-2 | `TransferCause .expropriation` | 영 §14④(19892·24359호) → §18③3 | 2007-02-28, 2013-02-15 | `Supplied` | 없음 (85누517은 1981) |
| V6-3 | `Transferred` (`actor = trustee`) | 법 §10⑧, 15223호 (위탁자가 공급) | 2018-01-01~2021-12-31 | 위탁자 거래인데 `¬ Supplied`. 날짜 조건은 보조정리 `not_supplied_of_actor`에만 있고 정의에는 없음 | 없음 (2012두22485는 2009) |
| V6-4 | `BusinessTransfer`/`Excluded` | 법 §10⑧2(뒤의 ⑨2) 단서, 12167호 (양수인 대리납부 시 공급) | 2014-01-01 이후 양도 | `Excluded`. 규칙 주석은 미반영이라고 적음 | 없음 |
| V6-5 | `PersonalSupply` | 법 §10④ 후단, 16101호 (실비변상·복리후생 제공 제외) | 2019-01-01 | `PersonalSupply` | 없음 |
| V6-6 | `BusinessGift` | 구 영 §16② 3호(23595호, 특별재난지역 물품) → 영 §20 2호; 3호(27838호, 자기적립마일리지) | 2012-02-02, 2017-04-01 | `BusinessGift` | 없음 (96누5063은 그 전) |
| V6-7 | `TransferCause .sale` | 영 §18③4, 33271호 (도시정비법 §64④ 매도청구 양도는 공급 아님) | 2023-02-28 | `Supplied` | 없음 |
| V6-8 | `TransferCause .materialsToProcessor` | 영 §18②3 단서 (§31①5 영세율 반출은 제외 = 공급) | 2013-07-01 (수출 규정은 2012-02-02) | `¬ Supplied` | 없음 (해당 증명은 모두 2000 전) |
| V6-9 | `SelfSupply` 타사업장 반출 | 구 영 §15② 단서, 11285호(1983-12-29) → 법 §10③ 단서 (총괄납부·사업자단위과세는 제외) | 1983-12-29 판부터 확인 | `SelfSupply` | 없음 (`otherSiteForSale`을 쓴 사건 파일 없음) |

## 규칙별 판정

"맞음"은 적은 조문 판부터 최신 판(2026-12-25 시점 자료)까지 그 규칙이 결론을 낼 때 쓰는 요건이 뒤집히지 않았다는 뜻이다. 요건이 넓어져 규칙이 증명하지 못할 뿐인 것은 비고에 적었다.

### vat3 (납세의무자)

| 규칙 | 대조한 조문 판 | 판정 |
|---|---|---|
| `Supplies.own`, `.identity`, `.joint` | 법 §3 최신(18577호 뒤), 논리 결합 | 맞음 |
| `Supplies.consigned` | 구 §6⑤(1977) ↔ §10⑦(최신) | 맞음 (위탁자를 알 수 없는 때의 단서는 X가 위탁자라 해당 없음) |
| `Supplies.substance` | 국세기본법 §14① 2007~2020 | 맞음 |
| `Supplies.trust2018` | 법 §10⑧ 15223→16845호 | **틀림** V3-1 |
| `Supplies.trust2022` | 법 §3②③ 17653→18577호→최신 | 맞음 |
| `AuthorizedRuleApplies`, `DeemedCorporation`, `SeparateEntity` | 국세기본법 §13 1995~2019 | **틀림** V3-2 |
| `DeemedRealEstateDealer`, `InBusiness.dealer` | 시행규칙 §1(1977~2013) → §2②(최신) | 맞음 |
| `InBusiness.form`·`.sameLine`·`.incidental` | 법리 (법 §2 사업자 정의는 유지) | 확인 못 함 (법리의 존속은 대조하지 않음) |
| `JointForCoOwner` | 국세기본법 §25① 1998~2020 | 맞음 |

### vat17 (매입세액)

| 규칙 | 대조한 조문 판 | 판정 |
|---|---|---|
| `WrongPeriod` | 영 §75 2013~최신 | **틀림** V17-2·3 |
| `NoSupply`, `NoVat` | 법 §38·§39 최신 | 맞음 |
| `NoInvoice` | 법 §39①2, 영 §75 | **틀림** V17-5 |
| `FalseSupplier` | 영 §75 | **틀림** V17-4 |
| `FalseItem` | 법 §39①2, 16845호 | 맞음 (2020년부터 공급가액은 차액만 불공제하나 `Barred`는 범위를 말하지 않음) |
| `NoDeemedProof` | 영 §84 증명서류 요건 2013~ | 맞음 |
| `PreRegistration` | 구 영 §60⑨, 법 §39①8 | **틀림** V17-1 |
| `ExemptUse` | 법 §39①7 | 맞음 |
| `LandCost` | 구 영 §60⑥ → §80 (2013-07 뒤 변경 없음) | 맞음 |
| `OtherUsersExpense` | 법인세법 시행령 §49·§50 2013~ | 맞음 |
| `StockLandCost`, `ChainBar`, `NonOwnerLand`, `GoodFaithSupplier`, `SamePeriodConfirmed` | 법리 | 확인 못 함 |
| `MistakeExcused` | 영 §75 2호 | 맞음 |
| `LateIssueExcused` | 영 §75 3호 | 맞음 (넓어진 구간은 V17-2) |
| `IssueSpecialExcused` | 법 §34③ 2023·2026 개정 | 맞음 |
| `ProvisoExcused`, `Excused` | 위 결합 | **틀림** V17-2 |

### vat21 (영세율)

| 규칙 | 대조한 조문 판 | 판정 |
|---|---|---|
| `ExportSupply` | 영 §31① | **틀림** V21-4 |
| `LocalCreditSupply` | 시행규칙 §9의2 1986~ → §21 | **틀림** V21-1 |
| `OverseasService` | 구 법 §11①2 ↔ §22 | 맞음 |
| `RecipientQualifies` | 영 §33② 최신 | 맞음 |
| `ReceiptByBank` | 시행규칙 §22 최신 | 맞음 (송금·신용카드·수표·외화예금 방법은 어휘에 없어 증명 안 됨) |
| `ListedOk` | 영 §33②1 | 맞음 |
| `ForeignEarning` | 영 §33② | **틀림** V21-3 |
| `GovSupply` | 법 §24①1, 영 §33②6 | 맞음 |
| `DirectProcessing`, `ProcessingService` | 구 영 §26①2 → §33②3·4 | **틀림** V21-2 |
| `ZeroRated` | 위 결합 | 위 틀림을 그대로 받음 |
| `PracticeProtected` | 국세기본법 §18 2007·2010 | 맞음 |

### vat29 (과세표준)

| 규칙 | 대조한 조문 판 | 판정 |
|---|---|---|
| `DiscountExcluded` (`deductedUnderTerms`, `reducedByLaterEvent`) | 법 §29⑤1·6 2013~최신 | 맞음 |
| `LateChargeInBase` | 법 §29⑤5 | 맞음 |
| `GrantExcluded` | 법 §29⑤4 | 맞음 |
| `TipExcluded` | 영 §48 → §61④ | **틀림** V29-3 |
| `MileageRuleInForce` | 영 §61②9·10 (2018-02-13 뒤 §61 변경 없음) | 맞음 |
| `bondedImportBase` | 영 §61②5 | 맞음 |
| `PassThrough`, `discountClawback`, `inLieuOfObligation`, `materialFromCounterparty` | 법리 | 확인 못 함 |
| `agreedPrice`, `paidByThirdPartyForCustomer`, `gapToRelatedParty` | 법 §29③④ | 맞음 |
| `MethodAllowed` 금전 외 대가 | 법 §29③2, 영 §62 (2021 개정) | 맞음 |
| `MethodAllowed` 토지·건물 | 구 영 §48의2④ → 법 §29⑨, 영 §64 | **틀림** V29-1·2 |
| `MethodAllowed` 특수관계 임대 | 영 §62, 법인세법 시행령 §89② | 확인 못 함 (법인세법 §89②의 감정가 순위를 대조하지 않음) |

### vat6 (공급; 수용 시기 조건은 다른 작업이 고침)

| 규칙 | 대조한 조문 판 | 판정 |
|---|---|---|
| `Goods` | 구 법 §1② ↔ §2 1호 | 맞음 |
| `DealerByCount`, `AsBusiness` | 시행규칙 §1 → §2② | 맞음 |
| `TransferCause` 경매·수용 | 영 §18③ | **틀림** V6-1·2 |
| `TransferCause .sale` | 영 §18③4 | **틀림** V6-7 |
| `TransferCause .materialsToProcessor` | 영 §18②3 | **틀림** V6-8 |
| `TransferCause` 그 밖(교환·현물출자·대물·가공·담보·물납·신탁 설정) | 영 §18, 법 §10⑨ | 맞음 |
| `Transferred` 수탁자 | 법 §10⑧ | **틀림** V6-3 |
| `OpenAtSupply`, `CausedBeforeClosure` | 논리·법리 | 확인 못 함 |
| `Omissible` | 영 §23 2014·2018·2025 | 맞음 |
| `BusinessTransfer`, `Excluded` | 법 §10⑨2, 영 §23 | **틀림** V6-4 |
| `NotBusinessTransfer` | 영 §23 (업종 추가·변경 허용) | 맞음 |
| `Excluded`의 담보·물납 | 법 §10⑨1·3 | 맞음 |
| `InputOk`, `ClosureSupply` | 법 §10①⑥ | 맞음 |
| `SelfSupply` | 법 §10①~③ | **틀림** V6-9 (면세 갈래의 2024 비과세사업 추가는 어휘에 없음) |
| `PersonalSupply` | 법 §10④ | **틀림** V6-5 |
| `BusinessGift` | 법 §10⑤, 영 §20 | **틀림** V6-6 |

표에 따로 적지 않은 결합 규칙 `Liable`, `Supplies`, `Barred`, `Supplied`는 갈래의 판정을 그대로 받는다.

대조의 깊이는 행마다 다르다. 2013-07-01 전부개정 뒤는 조문의 판별 차이를 보았지만, 일부 "맞음"(영 §33의 2020년 전, §84, `RecipientQualifies`, `NoSupply`·`NoVat`, `agreedPrice`)은 최신 문언이나 핵심 문구의 유무를 확인한 것이다.
2013년 전 구 조문과 전부개정 조문은 모든 규칙에서 문장 단위로 맞대지는 않았다.

## 걸리는 증명이 없다고 본 근거

- vat17 증명 가운데 판결이 2013년 이후인 것은 2013두6527(2009년 거래), 2012두20618(2008년), 2012두28056(2006년)이다. 나머지는 판결이 2010년 이하다.
- vat3의 증명은 2003두5754(2008 전), 2018두33005(2009년), 82누546, 90누6958, 92누5225다.
- vat21의 관련 술어 증명(2005두12718 1996년, 2016두49679 `absent`, 88누2182, 99두9247)과 vat29의 토지·건물 증명(86누229, 86누647, 89누169)은 각 경계 전이거나 해당 사실이 다르다.
- vat6의 경매·수용 증명(84누330, 85누517, 90누6873, 94누15424)은 1996년 이전 사건이다.

## 못 본 것

- 법리만으로 된 규칙(위 표의 "확인 못 함")이 뒤의 판례·입법으로 바뀌었는지. vat29 특수관계 임대의 법인세법 시행령 §89②.
- 규칙이 아닌 `World.base` 기본값, 대장의 쟁점별 전제는 대상이 아니었다.
- 조문 개정은 위 표에 적은 조·항을 보았다. 조세특례제한법 등 다른 법률의 특례(매입자발행세금계산서, 조특법상 영세율·공제)는 보지 않았다.
- 부칙은 틀림으로 적은 개정의 시행일·적용례를 확인했다. V6-8(2013-07-01 전부개정 영)과 V6-9(1983 영)의 부칙 적용례는 읽지 않았다.

## 사람이 정할 것

- 어휘에 없는 사실(분배 여부, 감정가액 유무, 별도 세금계산서, 상호주의, 업종 등) 때문인 틀림을 필드 추가로 고칠지, 규칙에 시행 기간 상한을 둘지.
- 규칙 주석이 이미 "옮기지 않았다"고 적은 V3-2, V29-2, V6-4를 결함으로 다룰지.

## 반례 (저장소에 넣지 않은 `Probe.lean`)

`d7911d5e`를 푼 임시 폴더에서 다섯 `Rules` 모듈을 빌드하고 `lake env lean`으로 컴파일했다.

```lean
import VerifiedJudgeKr.VAT.Taxpayer.Rules
import VerifiedJudgeKr.VAT.InputTax.Rules
import VerifiedJudgeKr.VAT.ZeroRate.Rules
import VerifiedJudgeKr.VAT.TaxBase.Rules
import VerifiedJudgeKr.VAT.Supply.Rules

namespace V3
open VJK.VAT.Taxpayer
-- V3-1 2020년 신탁(지정개발자 정비사업) 처분: 규칙은 위탁자의 공급으로 증명
example : Supplies { World.base with supplier := some .trustee, xIsSettlor := true, supplyYear := some 2020 } :=
  .trust2018 2020 rfl rfl rfl (by decide) (by decide) (fun h => h)
-- V3-2 2010년 인가 단체: 수익 분배 여부를 묻지 않고 법인으로 봄
example : DeemedCorporation { World.base with unincorporated := True, orgAuthorizedOrRegistered := true, supplyYear := some 2010 } :=
  ⟨trivial, .inr ⟨rfl, .inl ⟨2010, rfl, by decide⟩⟩⟩
end V3

namespace V17
open VJK.VAT.InputTax
-- V17-1 2014-05-01 매입, 2014-07-15 등록신청(75일): 법으로는 공제, 규칙은 불공제
example : Barred { World.base with supplyYear := some 2014, beforeApplication := some true, daysToApplication := some 75 } :=
  .inr <| .inr <| .inr <| .inr <| .inr <| .inr <| .inr <| .inl ⟨.inl rfl, .inr (.inr ⟨75, rfl, by decide⟩)⟩
-- V17-2 2016년 1기 공급, 확정신고기한 안(2기) 발급, 거래 확인
def late : World := { World.base with supplyYear := some 2016, supplyPeriod := some 20161, issuedPeriod := some 20162,
                                       issuedAfterPeriod := some true, confirmed := True }
example : Barred late := .inr <| .inr <| .inl (.inl rfl)
example : ¬ ProvisoExcused late ∧ ¬ Excused late := by
  simp [ProvisoExcused, Excused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed, IssueSpecialExcused,
    NonOwnerLand, GoodFaithSupplier, late, World.base]
end V17

namespace V21
open VJK.VAT.ZeroRate
-- V21-1 2015년 공급 뒤 기한 안에 개설된 내국신용장
example : ¬ LocalCreditSupply { World.base with supplyYear := some 2015, localCredit := some .openedAfter } := by
  simp [LocalCreditSupply, World.base]
-- V21-2 2005년 직접 도급 임가공(부가가치세를 따로 적은 세금계산서를 냈는지 묻지 않음)
example : ZeroRated { World.base with supplyYear := some 2005, exporterDirect := some true } :=
  .inr <| .inr <| .inr <| .inr <| .inr (.inl rfl)
-- V21-3 2017년 외화획득 용역(상호주의를 묻지 않음)
example : ZeroRated { World.base with supplyYear := some 2017, recipient := some .foreign, hasPE := some false,
                                      payment := some .fxBank, listed := some true } :=
  .inr <| .inr <| .inr <| .inl ⟨⟨rfl, .inl rfl⟩, .inl rfl, .inl rfl⟩
-- V21-4 2015년 국외 수탁가공용 원료 반출
example : ¬ ExportSupply { World.base with supplyYear := some 2015, outbound := some .processing } := by
  simp [ExportSupply, World.base]
end V21

namespace V29
open VJK.VAT.TaxBase
-- V29-1 1995년, 감정가액이 있어도 기준시가 안분이 허용됨 (감정가 필드가 없음)
example : MethodAllowed { World.base with date := 19950101, setting := .landWithBuilding, basis := .apportionByStandardValue, recordedSeparately := some false } := ⟨rfl, .inl rfl⟩
-- V29-2 2020년, 구분 기재가 안분액과 30% 이상 달라도 안분은 불허
example : ¬ MethodAllowed { World.base with date := 20200101, setting := .landWithBuilding, basis := .apportionByStandardValue, recordedSeparately := some true } := by
  simp [MethodAllowed, World.base]
end V29

namespace V6
open VJK.VAT.Supply
def W (d : Nat) (c : Cause) : World :=
  { World.base with date := d, object := some .building, business := some .rental, usedInBusiness := some true,
                    cause := some c, actor := some .supplier }
theorem yes (d c) (h : TransferCause c) : Supplied (W d c) := ⟨.inl rfl, .inl ⟨⟨_, rfl⟩, rfl⟩, rfl, c, rfl, h⟩
-- V6-1 2010년 경매, V6-2 2014년 수용
example : Supplied (W 20100101 .auction) := yes _ _ trivial
example : Supplied (W 20140101 .expropriation) := yes _ _ trivial
-- V6-3 2019년 수탁자 명의 매매(담보신탁 아님): 위탁자의 공급인데 ¬Supplied
example : ¬ Supplied { W 20190101 .sale with actor := some .trustee } := by
  intro ⟨_, _, h, _⟩; simp [W, World.base] at h
-- V6-4 2015년 사업양도, 양수인이 대리납부
example : Excluded { World.base with date := 20150101, excluded := some [], vatCollectedAndPaid := some true } :=
  .inl ⟨.inl ⟨[], rfl, by simp⟩, fun h => absurd h.2 (by decide), fun h => absurd h.2 (by decide)⟩
-- V6-5 2019년 사용인 복리후생 목적 무상 제공
example : PersonalSupply { W 20190101 .sale with use := some .employeePersonal, paid := some false, inputDeducted := some true } :=
  ⟨⟨⟨_, rfl⟩, rfl⟩, rfl, trivial, rfl, fun _ => rfl⟩
-- V6-6 2018년 특별재난지역 물품·자기적립마일리지 전액 결제 증정
example : BusinessGift { W 20180101 .sale with use := some .giftToCustomers, inputDeducted := some true } :=
  ⟨⟨⟨_, rfl⟩, rfl⟩, rfl, fun h => h, by simp [W, World.base], fun _ => rfl⟩
-- V6-7 2024년 매도청구에 따른 양도
example : Supplied (W 20240101 .sale) := yes _ _ trivial
-- V6-8 2015년 영세율 대상 국외 수탁가공용 원자재 반출: 공급인데 ¬Supplied
example : ¬ Supplied (W 20150101 .materialsToProcessor) :=
  not_supplied_of_cause rfl (fun h => h)
end V6

namespace Extra
open VJK.VAT.InputTax in
-- V17-3 2020년: 공급시기(2기) 전인 1기에 발급받고 6개월 안에 공급시기가 옴
example : Barred { World.base with supplyYear := some 2020, supplyPeriod := some 20202, issuedPeriod := some 20201 } :=
  .inr <| .inr <| .inl (.inr (.inl ⟨20202, 20201, rfl, rfl, by decide⟩))
open VJK.VAT.InputTax in
-- V17-4 2020년 위탁매매를 일반매매로 발급(공급자 명의가 다름)
example : Barred { World.base with supplyYear := some 2020, differs := [.supplier] } :=
  .inr <| .inr <| .inr <| .inl ⟨by simp, fun h => h⟩
open VJK.VAT.Supply in
-- V6-9 1990년 총괄납부 사업자의 판매목적 타사업장 반출
example : SelfSupply { World.base with date := 19900101, business := some .manufacture, usedInBusiness := some true, use := some .otherSiteForSale } := ⟨⟨⟨_, rfl⟩, rfl⟩, .inr (.inr rfl)⟩
open VJK.VAT.TaxBase in
-- V29-3 1995년 봉사료: 음식·숙박·개인서비스 업종인지 묻지 않음
example : ¬ Included { World.base with date := 19950101, item := .tip, statedSeparately := some true, bookedAsRevenue := some false } := by
  simp [Included, TipExcluded, World.base]
end Extra

open VJK.VAT.InputTax in
-- V17-5 2016년: 과세기간 안에는 못 받고 확정신고기한 안에 받음
example : Barred { World.base with supplyYear := some 2016, invoiceReceived := some false } := .inr <| .inl rfl
```

## 고친 결과

기준은 `80e8fd1e`를 합친 `6c0ff9ea`다. 위 표와 규칙별 판정은 고치기 전의 상태다.

**상한을 둔 방법.** 각 영역 `Rules.lean`에 `opaque Undetermined (공포번호) (w : World) : Prop`를 두고, 뒤 개정이 닿는 갈래에만 이 조건을 붙였다. 값이 감춰져 있어 그 구간에서는 긍정도 부정도 증명되지 않는다. 공리는 늘지 않고 `World`에 필드도 없다. 새 구간의 결론은 만들지 않았다. 연도 단위 필드라 시행일이 해 중간이면 그 해 전체를 모름으로 두었다(2001·2016). 연도가 없는(`none`) 사건은 전과 같다. `Supply`·`TaxBase`의 `date`는 없음을 말할 수 없어, 날짜를 정하지 않은 사건에서는 긍정이 새로 서지 않는다(`TaxBase`의 0은 옛 규칙).

| # | 결과 | 내용·이유 |
|---|---|---|
| V3-1 | 고침 | 2020·2021년 위탁자 신탁 매매는 `Supplies` 결론 없음 |
| V3-2 | 안 고침 | 2008년 상한을 두면 증명 1건이 내려간다(2003두5754, 공급 연도 사실이 없음) |
| V21-1 | 고침 | 2001년 이후 사후 개설은 `LocalCreditSupply` 결론 없음(193호 부칙 ②) |
| V21-2 | 고침 | 2001년 이후 직접 반출 임가공은 `DirectProcessing` 결론 없음(17041호 부칙 ⑦) |
| V21-3 | 고침 | 2016년 이후 `listed` 갈래는 결론 없음(26983호 부칙 3조). 나머지 갈래는 2002년 전 공급이라 그대로 |
| V21-4 | 안 고침 | 23595호 부칙 4조가 "시행 후 최초로 신고하거나 경정·결정하는 분"이라 공급일 경계를 확정할 수 없다. 99두9247도 공급 연도 사실이 없어 상한을 두면 내려간다(시험하지 않고 사실 목록으로 확인) |
| V29-1 | 부분 고침 | 1991년 이후 감정가액 안분의 `¬ MethodAllowed`를 없앴다(13199호 부칙 ②). 감정가액이 있을 때 기준시가 안분을 긍정하는 쪽은 그대로다. 그쪽에 상한을 두면 1건이 내려간다(89누169) |
| V29-2 | 안 고침 | 2019년 상한을 두면 3건이 내려간다(86누229, 86누647, 89누169. 날짜 사실이 없음) |
| V29-3 | 안 고침 | 뒤 개정이 아니라 1984년부터의 업종 요건이다. 업종 필드가 없어 기간 상한으로 표현할 수 없다 |
| V6-1·2 | 병합으로 고쳐짐 | `ed28336d`·`80e8fd1e`. 2010년 강제경매·2014년 수용은 `¬ Supplied`가 선다 |
| V6-3 | 안 고침 | 수탁자 갈래를 더하면 `Transferred`의 증명 모양이 바뀌어 상한과 무관한 긍정 증명의 항까지 깨진다(사건 파일 11개: 80~90년대 다수와 2018두33005 등). 생성 파일을 다시 써야 한다. 15223호 부칙은 읽지 않았다 |
| V6-4 | 고침 | 2014년 이후 `BusinessTransfer` 결론 없음(12167호 부칙 5조). `NotBusinessTransfer`는 그대로 |
| V6-5 | 고침 | 2019년 이후 `PersonalSupply` 결론 없음 |
| V6-6 | 고침 | 2012-02-02 이후 `BusinessGift` 결론 없음 |
| V6-7 | 안 고침 | 매매에 2023-02-28 상한을 두면 사건 파일 27개의 증명이 내려간다(날짜 사실이 없음) |
| V6-8 | 안 고침 | 경계는 2013-07-01 이후 공급분(24638호 부칙 2조)이다. 반출이 공급이 되는 쪽이라 상한이 `¬ Supplied`를 약하게 만들고, 날짜 사실이 없는 2건(90누3157, 99두9247)이 내려간다(시험하지 않고 사실 목록으로 확인) |
| V6-9 | 고침 | 1984-01-01 이후 타사업장 반출은 `SelfSupply` 결론 없음(11285호 부칙 2조, 총괄납부 필드 없음) |

반례: V3-1, V21-1·2·3, V29-1, V6-4·5·6·9는 고치기 전 규칙에서 컴파일되고 고친 뒤 실패한다. 고친 뒤 각 사안의 결론이 `Undetermined`와 동치임도 확인했다(V29-1은 감정가액 안분 사안).
