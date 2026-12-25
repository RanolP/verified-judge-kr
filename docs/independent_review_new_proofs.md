# 새로 증명된 45개 쟁점의 독립 검토 (task ct_71e01c0f)

비교 기준 커밋: `4a77700820bc`. 검토자는 이 증명을 만들지 않았다. 대장·Lean·규칙은 고치지 않았다.

판정: **맞음** / **틀림**(내려야 함) / **고침**(고칠 것 있으나 증명은 유지) / **표시**(소유자가 정함) / **확인 못 함**.
"표시"는 다툼이 된 유일한(또는 결정적인) 요건을 `assessments`로 받은 것이다. 결정적인 규칙의 출처가 증명 대상 판결뿐인
경우(자기 법리)와 목표가 사실 하나를 되풀이하는 경우도 여기에 넣었다.
문장 번호는 대장의 번호다(s: 대법원, a: 원심, b: 제1심, m: 참조조문 표기).

## 쟁점별 판정

| 영역 | 쟁점 | 판정 | 근거 문장 | 규칙 | 비고 |
|---|---|---|---|---|---|
| nts26 | 2006두11750-1 | 맞음 | s16, s23, b42-b46, a15-a17 | `Period.nonFiling`, `StartsOn.filing`, `within_of_seven` | 무신고는 제1심의 적극 인정(b45-b46)이고 원심이 인용(a15-a17), 대법원 수긍. a1 기산일은 다툼 없는 법 적용 |
| nts26 | 2013두7667-1 | 표시 | s10, s14, s16, b50 | `Period.fraud`, `FraudEvasion` | a1(부정행위)·a2(포탈)가 5년/10년을 가르는 유일한 다툼. 대법원 자신의 판단(s16) |
| nts26 | 2013두7667-2 | 표시 | 위와 같음 | 위와 같음 | 위와 같음(2004 사업연도) |
| nts26 | 2017두69991-1 | 표시 | s15, s18, s23, a27 | `Period.base`·`nonFiling` | a1 ¬부정행위가 유일한 다툼. 무신고 7년이든 5년이든 만료라 신고 여부와 무관 |
| nts26 | 2017두69991-2 | 표시 | s15, s18, s23, a27 | 위와 같음 | 위와 같음(2005 귀속) |
| nts26 | 2017두69991-3 | 표시 | s14, s16, s18, s22, a27 | `Period.base` | a1·a2(¬부정행위, 같은 명제 두 번). 7년이면 기간 안이므로 f7(기한 내 신고, s14)이 결과를 가른다. s14 "명의자들의 명의로 신고"는 원고 명의분 포함, 법원도 5년 적용(s23) |
| metro13 | 2011두12726-1 | 표시 | s9, s10, a11-a16, a35 | `MergerExcluded`(`merger_branch`) | 다툼은 제7항의 적용범위뿐인데, 그 확장 법리의 출처가 이 판결 하나다(s9). a1 `BothOld`(a35)·a2 `fromMerger`(s10의 사실 묘사)를 받는다. a3 5년 이내는 a14(2005.6.1.)·a15(2009.3.24.)로 사실에서 낼 수 있다. 목표 `Excepted`는 `Heavy`와 논리적으로 배타적이지 않으나 `Heavy`는 전제에서 나오지 않는다 |
| metro13 | 82누418-1 | 표시 | s8, s9, a8-a10 | `AfterScope`·`BeforeScope`(`fixed_asset_use`) | a1 ¬업무직접사용이 유일한 다툼. a2 `creditPurpose`는 증명에 안 쓰임 |
| metro13 | 82누42-1 | 표시 | s13, a8, a26 | 위와 같음 | a1 ¬업무직접사용이 유일한 다툼. 날짜·시행령 버전(제9439호)은 맞음 |
| metro13 | 83누357-1 | 표시 | s15-s19, a9 | `AfterScope`(`fixed_asset_use`) | a2 업무직접사용(사택)이 유일한 다툼(s15). 목표는 `Heavy`가 아닌 `Scope`: 전입·소재지 요건은 판단 없음(약하지만 공허하지 않음). a1 5년 이내(s16)는 등기 시점을 말하는 구절 |
| metro13 | 85누630-1 | 표시 | s9-s13, a8 | 위와 같음 | a1 ¬사업에 사용이 유일한 다툼. 제11751호 전 문언의 사용 요건(s10)과 날짜 맞음 |
| gift45 | 2011두8765-2 | 표시 | s13-s17, s15, a53 | `Returned`(`return_within_period`) | 판단 전제 없음. 다툼인 "명의신탁·제3자 명의 반환에도 제31조 제4항 적용"은 이 판결의 법리(s14)를 규칙으로 옮긴 것(다른 출처 2005두10200은 처분대금 반환 부분). 사실(s15)·결정 전 반환(a53)은 맞음 |
| gift45 | 2019두36971-3 | 표시 | s32, s47-s51 | `Repeated`(`Origin.retained`) | 오늘 추가된 갈래(96fb21f7)의 근거가 이 판결 s32 하나이고 `rules.json` doctrines에 미등록. a2 `priorDeemable`(s51)은 그 법리의 전건. 같은 전제로 `Deemed w`도 증명됨(설계상 배제 사유가 `Deemed` 밖) |
| gift45 | 90누5450-1 | 표시 | s8, a9 | `Excepted`·`NoAvoidance`(`avoidance_gift_tax_old`) | a2 ¬증여세 회피 목적이 유일한 다툼. 법리는 다른 판결 4건이 뒷받침. 등기일 선언합(a9)은 맞음. 같은 전제로 `Deemed w`도 증명됨(아래 컴파일). 배제 사유는 `Deemed` 밖의 `Excepted`다 |
| acq10 | 2007두17373-1 | 표시 | s9, s10, a26-a28 | `CostLawful`·`CostIn`(`cost_scope`) | a1 `paidAsPrice`와 a2 ¬`otherObject`(a28, 원고 주장 배척 문장)가 다툼 전부. 목표의 둘째 연언지는 a2 그대로다. `CostLawful`만은 a1 없이 f6 `costKind = .price`(직접비용)로도 선다 |
| acq10 | 2009두5343-1 | 표시 | s10, s11, b14 | `CostGrounded`·`.prep`(`necessary_prep`, 2009두22034도 근거) | a1 `necessaryPrep`이 유일한 다툼. 목표는 "포함 근거 있음"뿐(지급원인 시기는 증명 안 함) |
| acq10 | 83누316-1 | 맞음 | s15, a10, a20 | `ActualBaseOk`·`.corpBooks`(`regardless_of_report`) | 장부 입증(s15)은 다툼 대상이 아니고, 다툼(무신고여도 장부가액)은 조문이 푼다 |
| inh60 | 2005두5574-1 | 표시 | s10, s11, a150-a152 | `HardToAssess`, `not_market_of_not_sound` | 목표(`∀ e, ¬ MarketValue`)가 a1(4억 거래는 시가 아님, s10)과 a2(그 밖에 시가 방법 없음, a152)의 합이라 규칙이 더하는 것이 거의 없다. a1이 다툼의 핵심. `Lawful`이 아닌 요건 하나 |
| inh60 | 2008두4770-1 | 맞음 | s11-s14, b16, b53 | `Lawful`·`DeemedMarket` | 다툼인 상장주식 시가는 조문(제60조 제1항 후문)에서 나온다. a2 ¬`reasonableTrade`(s13)는 목표의 둘째 연언지 그대로이나 합리성은 판단 전제가 원칙(가이드 6). `method = .supplementary`는 이름과 달리 후문 간주시가 산정을 가리키는 표기 |
| lease3 | 2000다24078-2 | **틀림** | s14-s16 (s8-s19 전부) | `DemandEstoppel`(출처: 이 판결과 2016다248431, 6d027aed에서 추가) | a1 `buyerReliedOnDemand`는 "낙찰자가 믿었다"를 포함하는데 인용 s16은 임차인의 배당요구와 뒤의 주장만 말한다. 신뢰는 법리 문장 s15에만 있고 원고가 믿었다는 인정 문장이 없다. 그 전제 자체가 신의칙 위반 판단의 바꿔 말하기여서 증명은 `rival = 매수인` + 전제 = 결론. 같은 전제로 `Opposable w`도 증명됨. **반론**: s14 끝·s15는 매수희망자의 신뢰를 일반론으로 인정하고 s16이 "위의 법리에 따라" 적용하므로, 이를 구절로 인정하면 "표시"다. 다만 사건 차원의 적용 문장은 결론(s16) 자체라 가이드의 순환 금지에 걸린다고 봤다. 대장 note도 "사람이 정한다" |
| lease3 | 2016다248431-1 | 표시 | s11, s25, s26 | `DemandEstoppel` | 신뢰는 s25가 원고에 관해 인정한다. 다만 술어가 신의칙 위반 요건 전부를 한 `Prop`으로 묶어 결론에 매우 가깝다(배당요구 s16·s17은 어휘가 없어 증명에 안 쓰임). 같은 전제로 `Opposable w`도 증명됨 |
| pit39 | 96누19154-1 | 표시 | s9, a13 | `Struck`·`Ref.disputed`(`disputedClaim`: 96누2200·96누19154·2017두56575) | a1 `disputeReasonable`이 유일한 다툼 |
| pit39 | 96누2200-2 | 표시 | s8, s13, s15 | 위와 같음 | a1이 유일한 다툼. 1990년 귀속(s8)·판결 확정(1992) 맞음. `item`·`completed`는 증명에 안 쓰임 |
| vat26 | 2010두3527-1 | 표시 | s10, s12 | `GovernmentSupply`(`stateNameAccount`) | a1 `account = .own`(자기 명의·계산)이 유일한 다툼 |
| vat26 | 2010두3527-2 | 맞음 | s12, s22, s23, b9, b25 | `AgentBodyExempt` | 판단 전제 없음. 2006. 7. 1. 시행은 대통령령 제19329호 부칙 제1조 단서로 확인(LEGALIZE_KR). `govAgentBody`(b25)는 다투어지지 않은 지위 |
| vat6 | 90누4785-2 | 맞음 | s8, s9 | `ClosureSupply`(`cause_before_closure`) | 판단 전제 없음. 계약 1987. 9. 2. < 폐지 9. 18.(s8). 판결의 이유 설시는 "폐업 후 곧바로 양도"이고 계약일 기준은 뒤 판결의 법리다(대장 note에 적혀 있음) |
| vat6 | 95누12132-2 | 맞음 | s9-s11 | 위와 같음 | 판단 전제 없음. 계약 1991. 6. 26. < 폐업일 1992. 5. 29.(s10) |
| acq7 | 2015두52296-3 | 표시 | s19, s20 | `Liable`·`PropertyLiable` | a1 ¬`decedentOwned`(원심의 "교회 소유·명의신탁" 전제를 s20이 수긍)가 유일한 다툼. 대장에도 순환 표시 |
| adm19 | 2007두18284-2 | 맞음 | s10, b18 | `Barred.refundDecision`(`refund_internal`) | 판단 전제 없음. 환급거부 행위(b18)라는 사실에 법리(기존 판결 2001두8780)를 적용 |
| cit28 | 2013두12324-1 | 표시 | s11, s17, s18, b40, b81, b85, b87 | `RealtyBody`·`Restricted`·`DemolitionExempt`(`purpose_restriction`·`foreseen_demolition`은 출처가 이 판결뿐) | 다툰 예외를 모두 판단 전제로 받음: a4 ¬`blocksPurpose`, a5 `demolitionForeseen`(b81 "사옥 신축 목적 취득"), a6 ¬`justified`(목표 연언지 그대로). a3 5년 경과는 f1·f3 날짜로도 확인되고 제1토지에만 맞음 |
| cit34 | 2017두36588-1 | 표시 | s14, s19, b9 | `LossDeductible`(`.insolvency`) | a1 `confirmedBeforeMerger`(회수불능 객관적 확정)가 유일한 다툼. 신뢰보호·가산세는 목표 밖 |
| cit41 | 2011두20369-1 | 맞음 | s9-s11, b16 | `OfficeWrong`·`basis`(`.exchange → marketValue`) | 판단 전제 없음. "교환 취득 자산의 취득 당시 시가"는 시행령 제72조 문언(s9). 준 주식 시가(`givenMarketValue`)와 가르는 해석은 s10 |
| gift38 | 2017두57899-2 | 표시 | s18, s32, s44, a78-a81 | `Lawful`·`h.cause`(제42조 제1항 제3호·제3항) | a1 `justCause`(거래 관행상 정당한 사유)가 유일한 다툼. a2 ¬특수관계(a79)는 증명책임에 따른 판단 |
| ltx106 | 2011두5551-1 | 표시 | s14, s15, s17, s18, b28, b52 | `SepHousing`·`HousingPlanExempt`(`plan_subject`는 출처가 이 판결뿐) | 판단 전제 없음, 사실은 맞음. 전합의 다툼(승인 대상이 아니면 의제 분리과세 없음, s15·s17)은 다수의견을 규칙으로 옮긴 것(반대의견 3인) |
| lux13 | 85누68-1 | 표시 | s14, s15, a14 | `Heavy`(취득세 고급오락장) | a1 ¬`attachedLand`("나대지를 매수")가 유일한 다툼. 파기 지적된 원심 이유(s19)는 안 씀 |
| ntc9 | 83누22-1 | 표시 | s10-s12, a15 | `OmissionNotVoid`·`VoidableOnly` | 판단 전제 없음. 그러나 `.basis` 갈래의 근거가 이 판결 하나(규칙 = 결론: 산출근거 누락은 무효 아님). 작성일자 누락은 목표에 없음 |
| nts81 | 2023두41659-1 | 표시 | s14, s24, s27, s28, b12 | `NoticeDefect`·`NoticeExcuse .limitation = False`(`limitation_not_notice`는 출처가 이 판결뿐) | 판단 전제 없음. 다툼(제척기간 3개월이 통지 예외인가)의 답이 규칙. `noticeRaised = [.limitation]`은 다른 주장 사유가 없다는 닫힌 목록. 특별한 사정(s24)은 주장되지 않아 목표에 없음 |
| pit127 | 84누267-3 | 맞음 | s12-s14, a27 | `ClassBWage` | 판단 전제 없음. 본사 직접 지급(s12)은 수긍된 사실. 목표는 을종 해당까지(원천징수처분 위법은 아님), 1976년분만 |
| pit101 | 2008두1849-1 | 표시 | s13, s15, s22, a19, a150 | `Denied`·`Market.supplementary` | a1 `marketHardToFind`(시가 산정 곤란)가 핵심 다툼(감정가·거래가 배척의 결론). 거래 후 탈루 소득 반영(s17-s19) 항변은 목표에 따로 없고 f7 값에 녹아 있음 |
| pit94 | 2007두4490-1 | 표시 | s10, m1, b13 | `Taxable`·`ShareItem`(`enumeration`) | a1 ¬`sameAsShare`(신주인수권은 주식과 동일하지 않음)가 유일한 다툼 |
| pit96 | 92누15352-2 | 표시 | s8, s12 | `CeilingExceeded`(`ceiling`: 선행 판결 83누106 등이 근거) | 판단 전제 없음. 그러나 f1 `standardGain ≤ transferPrice`(s12 "범위 내에서 계산한 처분")가 곧 목표라 증명 내용이 사실 하나. 처분 내용을 적은 것이라 틀림은 아님(6d027aed에서 필드 뜻을 '과세한 차익'으로 바꿈) |
| vat17 | 2006두18522-1 | 표시 | s12, a28 | `Barred`·`OtherUsersExpense`(구 법인세법 시행령 제50조 제1호 준용) | a1 `directlyUses = false`, a2 `otherMainlyUses = true` 두 판단이 요건 전부. 동업 지위 승계 주장 배척(a28 '증거가 없다')은 반대 사실로 바꾸지 않음 |
| vat21 | 2004두12117-1 | 표시 | s9, s10, s13, a15, a66 | `ZeroRated`·`ReceiptByBank`(대행사 수령 갈래의 근거는 이 판결), `quasi_agent` | a1 `quasiAgent`(다툼이 된 성격 규정)가 유일한 판단 전제. 대행사 수령 = 원고 수령은 이 판결 법리 |
| vat3 | 82누546-1 | 표시 | s8, s9, a8 | `Liable`·`Supplies.substance`(국세기본법 제14조), `InBusiness.sameLine` | a1 `substantivelyOwn`("실질상 및 사실상 원고에게 귀속")이 다툼의 결론. 전제 f1은 s8이 그만큼 말함 |
| vat29 | 2007두10389-7 | 맞음 | s30, s31, a180 | `MethodAllowed`(`nonMoneyConsideration` 갈래) | a1 대가관계는 s31이 직접 말하지 않고 s30·s31을 이어 읽은 것. 목표는 basis(받은 현물 가액) 사실로 갈림. 파기 부분(대손세액)과 무관 |

## 집계

45개 모두 봤다. 맞음 10, 틀림 1, 고침 0, 표시 34, 확인 못 함 0.

- 틀림: lease3 2000다24078-2.
- "표시"의 갈래(겹칠 수 있다). 소유자가 기준을 정하면 함께 처리할 수 있다.
  - 다툼이 된 요건을 판단 전제로 받음: 대부분.
  - 규칙(갈래)의 출처가 그 판결뿐: metro13 2011두12726-1, gift45 2011두8765-2·2019두36971-3, ntc9 83누22-1,
    nts81 2023두41659-1, ltx106 2011두5551-1. cit28 2013두12324-1과 vat21 2004두12117-1은 일부 갈래가 그렇다.
  - 목표가 전제 하나와 거의 같음: pit96 92누15352-2, inh60 2005두5574-1.
- 판정은 유지하되 손볼 것: `Origin.retained`의 근거 법리가 gift45 `rules.json` doctrines에 없다(2019두36971-3).
  metro13 82누418-1의 a2 `creditPurpose`, pit39 96누2200-2의 `item`·`completed`는 증명에 쓰이지 않는다.
  metro13 2011두12726-1의 a3(5년 이내)은 날짜 사실에서 낼 수 있다.

## 반대 결론 컴파일

`lake build`로 사건 모듈 41개를 만든 뒤, 임시 폴더의 파일을 `LEAN_NUM_THREADS=2 lake env lean <파일>`로 컴파일했다.
임시 파일은 레포에 두지 않는다.

1. 자동 검사(`All.lean`): 45개 쟁점마다 `rules.json` goals에서 증명한 목표와 반대 방향에 있는 목표 274개를
   사건 파일의 `model`(전제를 모두 만족함이 `consistent`로 증명되어 있음)에 대해 `¬ O model`, `O model`로 시험했다.
   - 188개: `¬ O model` 성립. 전제에서 `O`가 나올 수 없다.
   - 48개: `O model` 성립.
   - 38개: 둘 다 자동으로 못 풀었다.
2. 손으로 쓴 예제(`Manual.lean` 18개, `M2.lean` 1개): 둘 다 exit 0.

| 대상 | 결과 |
|---|---|
| nts26 6개 | `Within`·`Expired`는 함께 설 수 없음(`startsOn_unique`·`period_unique`). 6개 모두 반대 결론 불가 |
| pit39 2개 | 사건 모델에서 `¬ Attributed`. 모델의 `disp = true`이므로 `Upheld`는 서지 않음 |
| adm19 2007두18284-2 | 모델에서 `¬ Reviewable` |
| acq10 2007두17373-1, 83누316-1 | 모델에서 각각 `¬ CostUnlawful`, `¬ ActualBaseBarred` |
| acq10 2009두5343-1 | 사건 모델에서는 `CostUnlawful`도 참(지급원인 시기 전제가 없음). `costBeforeAcq = some true`를 더한 모델은 전제를 만족하고 `¬ CostUnlawful`이라 전제에서 도출되지는 않음. 약한 목표 |
| lease3 2000다24078-2, 2016다248431-1 | 같은 사실 전제로 `Opposable w` **증명됨**. `OppDefeated`(항변)를 `Opposable`이 빼지 않는 구조 |
| gift45 2019두36971-3 | `Findings`·`Assessments`로 `Deemed w` **증명됨**. 모델에서 `Deemed ∧ Repeated` |
| gift45 90누5450-1 | 모델에서 `Deemed ∧ Excepted` |

법원 결론은 "본문 요건 ∧ 배제 사유 없음"이므로 위 `Opposable`·`Deemed`는 모순이 아니라 설계다. 다만 목표
이름만 세면 반대쪽 술어도 선다. gift45 2011두8765-2의 `Deemed w`는 전제에서 나오지 않는다(`¬ Deemed model`).
증명한 목표의 부정(`¬ G`) 꼴(pit101, inh60 2005, vat3)은 `holding`과 `consistent`가 있으므로 나올 수 없다.

`O model`이 참인 나머지는 다른 쟁점의 부분 명제(예: `¬ GovSupply`, `¬ ReauditDefect`, `TriggerMet`, `Included`,
`CostBarredOn w .named`)로, 사건 전제에 없는 사실이 기본값이라 참이 된 것이거나 결론과 양립한다. 이 쟁점의
법원 결론을 뒤집는 것은 찾지 못했다. 손으로 확인하지 않은 자동 미해결 부분 명제: lux13 `VenueListed`·`¬ Excepted`,
ntc9 `Omitted`, pit96 `¬ FilingGround`·`¬ DealGround`·`¬ DealKind`, lease3의 요건 부분 명제(`Perfected` 등).
어느 것도 증명한 목표의 반대 결론은 아니라고 읽었다(컴파일로 보인 것은 아니다).

## 앞 검토 기록과 비교 (판정 뒤에 읽음)

`docs/*.md`에서 45개 사건번호-쟁점번호가 나온 줄을 봤다. 문서 전체를 다시 읽지는 않았다.

- lease3 2000다24078-2: `opposite_check_main22.md`가 `Opposable w`를 이미 적었다. a1의 "낙찰자 신뢰" 근거가
  없다는 지적은 본 줄들에서는 찾지 못했다.
- vat21 2004두12117-1, vat3 82누546-1, vat26 2010두3527-1: 앞 기록도 "애매·사람이 정함"(vat3은 뒤 하급심 검토에서 "맞음").
- vat29 2007두10389-7, pit101 2008두1849-1: 같은 결론(pit101은 "조건부").
- ltx106 2011두5551-1: 앞 기록은 "맞음". 여기서는 자기 법리 기준 때문에 "표시"로 둔다.
- pit39 96누2200-2의 `Upheld`·`Struck` 동시 성립과 acq7 2015두52296-3의 상속 취득 충돌은
  `opposite_fix_*.md`에 고쳤다고 되어 있고, 위 컴파일에서도 반대 결론이 나오지 않았다.

## 확인의 한계

- 법령 버전: LEGALIZE_KR에서 직접 연 것은 2010두3527-2의 조특법 시행령 부칙 하나다. 다른 행의 버전·날짜 언급은
  규칙 주석과 판결문 문언을 대조한 것이며 법령 이력으로는 **확인 못 함**. 앞선 `statute_version_*.md`는 다시 검증하지 않았다.
- 상급심: 45개의 결론 판결은 대법원이다. 하급심 문장에서 받은 판단은 대법원 문장에서 수긍 여부를 확인했다
  (vat29 a180은 s31이 직접 말하지 않는다). 사건이 그 뒤 다른 절차에서 바뀌었는지는 보지 않았다.
- 판결문 대조: 대장의 대법원 문장이 원문과 빠짐없이 맞는지는 스크립트로 확인했고, 그 문장을 읽었다(주문·당사자 표시 같은
  절차 문장은 대부분 건너뜀). 하급심은 대장이 인용한 문장 66개를 읽었고 원문 파일 전체는 읽지 않았다.
