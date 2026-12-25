# 가려진 필드 충돌 점검: 소득·법인·증여·상속과 그 밖의 영역

기준 커밋 c99ab881. 규칙과 대장은 고치지 않았다. nts*·ntc9·adm19·acq*·vat*는 보지 않았다.

## 결과

- **결론이 틀린 증명은 찾지 못했다.** 값을 바로 적어서 반대 결론이 선 사례는 없다.
- 대장이 `none`으로 뒀지만 판결문(원심 포함)이 값을 말하는 곳이 있다(§3). 값을 채워도 결론은 그대로다.
- `.other`로 적은 유형 가운데 분류를 더 확인할 것이 있다(§4). 결론은 판결과 같다.
- 거짓·`¬` 가정 338건은 처음 점검에서는 원문과 대조하지 않았고(§5), 뒤에 모두 대조했다. 어긋남 0건, 사람이 정할 것 2건(§6.4).

## 방법

- **비운 필드는 결론을 뒤집을 수 없다.** 증명은 가정을 만족하는 모든 `World`에 대한 것이다. 값을 더 적어 넣어도 같은
  증명이 선다(가정이 서로 모순되지 않는 한). 그래서 `.other`·`none`·`[]`·거짓처럼 **적어 둔** 값만 가려진 충돌을 만든다.
- 증명된 쟁점의 그런 가정을 하나씩 `True`로 바꿔 컴파일했다(763회). 593회가 깨졌다(`.other`·`none`·`[]` 이름 검색 255, 거짓·`¬` 338).
  깨지지 않은 가정은 값이 무엇이든 결론에 영향이 없다.
- 법령 번호·날짜의 `none`은 판결문에 나오는 번호·날짜를 넣어 컴파일했다(65항목, 20항목에서 일부 값이 깨짐).
- 컴파일은 임시 파일로만 했다. Lean 프로세스는 2개 이하였고 전체 빌드는 하지 않았다.

## 1. 영역별 본 수와 결론이 기대는 필드

본 수는 증명된 쟁점 1189건 가운데 값 바꾸기 컴파일까지 한 1182건이다. 나머지 7건(모두 cit52, 쟁점 id의 접미사 때문에
자동 연결이 안 됨: 2003두13267-2-가·나, 2007두26711-2-①·②, 2008두9577-1-가, 2010두19294-1-(2), 2010두4599-2-가)은
사례 파일을 검색으로만 봤다. `.other`·`[]`는 없고, `none`은 2007두26711 두 건의 `lawBefore`·`decreeBefore`뿐이다.
이 두 증명은 `¬ rational` 부정(`a2`)만 쓰므로 그 값과 무관하다.

아래 필드는 규칙을 전부 읽어 뽑은 것이 아니라, **증명이 실제로 기대는 가정**에서 뽑은 것이다. 규칙에 부정 결론을 여는 필드가
더 있어도 대장이 비워 뒀으면 위 이유로 충돌이 생기지 않는다.
`otherControls`·`othersMoneyDeposited`·`otherArea`·`otherPurpose`·`otherDeemedRep`·`others`는 이름에 other가 들어 검색에 걸렸을 뿐,
"그 밖" 값이 아니다.

| 영역 | 증명 본 수 | 못 본 수 | `.other`·`none`·`[]`에 기대는 쟁점 | 그 가정의 필드(가정 수) | 거짓·`¬` 가정의 필드(많은 순, 가정 수) |
|---|---|---|---|---|---|
| cit19 | 30 | 0 | 0 | 없음 | accountingAllows 2, claimExisted 1, revenueBusinessCost 1, paid 1, owes 1, unrelatedGuarantee 1 |
| cit25 | 10 | 0 | 0 | 없음 | recipientIsGov 1, sameAssetRelayed 1 |
| cit28 | 18 | 0 | 0 | 없음 | directlyUsed 3, blocksPurpose 1, justified 1 |
| cit34 | 7 | 0 | 0 | 없음 | listedGuarantee 1, booked 1 |
| cit40 | 3 | 0 | 0 | 없음 | disp 1 |
| cit41 | 11 | 0 | 0 | 없음 | pvDiscountBooked 1 |
| cit52 | 73 | 7 | 13 | form 7, asset 2, lawBefore 2, appraisals 1, decreeBefore 1 | rational 31, claimHeld 2, benefitToRelated 2, noYield 1, fixedTerm 1 |
| cit67 | 27 | 0 | 2 | otherDeemedRep 1, attributee 1 | performed 4, exchangeGain 1, nominalDebt 1, retained 1 |
| cit93 | 28 | 0 | 9 | otherControls 9, ownerState 5 | obligedToPass 3, nominalLacksControl 2, secretInfo 1, swSourceCode 1, swCustomMade 1, swUsageBasedFee 1 |
| copyright | 82 | 0 | 0 | 없음 | holderLicense 14, specialGrantRecognized 3, infringementEasilyKnown 3, postingAwarenessApparent 3, onlyIncidentalInclusion 2, serverStorageProven 2 |
| defamation | 9 | 0 | 0 | 없음 | spreadLikely 4, circulable 1, reportExpected 1 |
| dui44 | 48 | 0 | 13 | actDate 13, lawBefore 8 | suspicion 4, custodyLawful 3, openToPublic 2, unableToBlow 2, safetyNeed 2, refusalClear 1 |
| farm69 | 19 | 0 | 11 | decreeBefore 6, spells 5 | zonedByProject 1, farmingNeed 1 |
| gift2 | 29 | 0 | 5 | reliedTaxPayer 3, deficit 1, othersMoneyDeposited 1 | directFromIssuer 3, resellPurpose 3, closed 3, presumptionRebutted 2, lenderRelated 2, isMajorShareholder 1 |
| gift35 | 18 | 0 | 0 | 없음 | closeFriend 5, grosslyLow 2, noJustification 1 |
| gift38 | 35 | 0 | 3 | basis 3 | related 2, acquiredFromIssuer 2, sellerUnderwriter 2, majorHolderRelated 1 |
| gift44 | 11 | 0 | 0 | 없음 | ownMeans 3, sourceExplained 3, specialAgent 1 |
| gift45 | 67 | 0 | 15 | lawBefore 14, lawAs 2, record 1, regDate 1, consent 1 | avoidance 9, consent 5, giftTaxAvoidance 3, ownerDiffers 3, assessedBeforeReturn 1, statutoryTrust 1 |
| gift48 | 8 | 0 | 0 | 없음 | used 2, specialCircumstance 1, obstacleResolvable 1, performed 1, delayForLegalReason 1, soldDirectlyDonated 1 |
| inh13 | 24 | 0 | 1 | lawBefore 1 | owed 6, principalInsolvent 2, usageUnclear 2, sideDeal 1 |
| inh60 | 42 | 0 | 1 | filedOn 1 | suppApplied 5, evidence 3, reasonableTrade 2 |
| lease3 | 53 | 0 | 1 | registered 1 | denialBarred 2, lessorAuthorized 1 |
| ltx106 | 16 | 0 | 0 | 없음 | cultivated 2, housingPlanApproved 1, saleAfterLease 1, completed 1, haltJustified 1 |
| pit101 | 15 | 0 | 0 | 없음 | 없음 |
| pit104 | 10 | 0 | 1 | decedentAcq 1, donorAcq 1 | 없음 |
| pit127 | 36 | 0 | 0 | 없음 | membersComprehensivelyLiable 2, paid 2, voluntaryPayment 1, netPaymentProven 1, separateDecisionForLater 1, noticeVoid 1 |
| pit17 | 13 | 0 | 0 | 없음 | 없음 |
| pit20 | 21 | 0 | 0 | 없음 | silvicultureBusiness 2, separateTradeObject 2, beyondPerformanceLoss 2, laborProvided 1, rootedInPropertyContract 1 |
| pit39 | 4 | 0 | 0 | 없음 | 없음 |
| pit80 | 26 | 0 | 0 | 없음 | 없음 |
| pit88 | 59 | 0 | 0 | 없음 | paidNearlyAll 5, excessSettled 3, returnedPromptly 2, shamRescission 1 |
| pit94 | 5 | 0 | 0 | 없음 | sameAsShare 1, reachedBuildingStage 1 |
| pit96 | 42 | 0 | 25 | transferDate 14, lawAsOf 10, assessDate 10, acqPrice 5, lawBefore 4, transferPrice 4, decreeAsOf 3, prelim 1, final 1, decreeBefore 1 | filingConfirmed 17, docsByFinalDeadline 1 |
| pit98 | 27 | 0 | 10 | lawBefore 9, decreeBefore 2, lastDue 1 | acquisition 4, unfinished 2, nearlyPaid 1 |
| pit_onehouse | 67 | 0 | 56 | others 63, decreeBefore 11, otherPurpose 4, otherArea 4, dwellingArea 3, transfer 3, lawBefore 1 | rebuilt 4, dwelling 4, transitional 3, specialApplies 1, appurtenant 1, subject 1 |
| prop107 | 13 | 0 | 0 | 없음 | trustRegistered 3, buyerPaidInFull 1, publicFacility 1 |
| tort766 | 103 | 0 | 2 | basis 2 | waived 3, obstructed 3, grosslyUnfair 1 |
| traffic3 | 37 | 0 | 3 | disobeyedSigns 1, policies 1, art4Policy 1, lawBefore 1 | directCause 6, unavoidable 3, ranRed 3, signalViolated 3, explicit 1, accusedDrove 1 |
| wage36 | 36 | 0 | 2 | listed 2 | paidWithin14 3, dismissalEffective 2, owed 1, worker 1, extAgreed 1 |

## 2. `.other`·`none`·`[]` 가정의 원문 대조 (질문 2·3·4)

판정 근거는 가정의 판결문 인용과, 필요한 곳은 대장의 다른 문장이다.

| 영역·필드 | 쟁점 | 값을 바로 적으면 | 판정 |
|---|---|---|---|
| cit52 `form = .other` 7건 | 2006두11224-1, 2016두54213-1, 92누114-1, 2006두125-1, 2006두19037-2, 89누4772-1, 95누18697-1 | 다른 유형 9가지로 바꾸면 모두 증명이 깨짐. 모두 `Denied`(긍정) | 반대 결론은 세우지 않았다. §4 |
| cit52 `asset = .other` | 2004누2804-1, 2007두14978-1 | 토지다. 열거에 토지가 없다 | 맞다 |
| cit52 `appraisals = []` | 95누5301-2 | 판결문이 "감정가격 자료 없음"이라 한다 | 맞다 |
| cit67 `attributee = .outsider`, `¬ otherDeemedRep` | 90누6163-1, 2005두8030-2 | 인용문과 같다 | 맞다 |
| cit93 `ownerState = .other`, `.us ∨ .other` | 2011두7311, 2017두59253, 2015두2611, 2010두25466, 2011두12917 | 케이만·델라웨어 | 맞다 |
| farm69 `tiller = .unknown/.other`, `spells = []` | 94누996, 92누11893, 87누402, 90누6293, 85누722 | 자경이 인정되지 않았다 | 맞다 |
| gift38 `basis = .general` | 2020두53224, 2021두44951, 2022두62208 | 처분 근거가 제4조 제1항 제4·6호의 준용이다 | 판결 취지와 맞다. `.convertible`·`.capIncrease`·`.valueIncrease`로 바꾸면 기존 증명(`generalLimit`)이 깨진다. 다른 증명은 만들어 보지 않았다 |
| gift2 `reliedTaxPayer = .otherPerson` | 98두11830, 2002두950-3, 2013두15224 | 납세의무자가 양도인이다 | 맞다 |
| gift2 `deficit = none` | 2013두25177 | `some 0`: 증명 문장만 고치면 같은 결론 | §3 |
| gift45 `record`·`regDate`·`consent` | 87누1052-2, 2014두43653 | 등기 없음, 합의 증거 없음 | 맞다 |
| inh60 `filedOn`, lease3 `registered` | 2025두32147-2, 94마2134-2 | 무신고, 주민등록 없음 | 맞다 |
| pit104 `decedentAcq`·`donorAcq` | 91누8548-2 | 상속·증여 취득이라는 말이 없다 | 맞다 |
| pit96 가액 `none`, `prelim`·`final = .none` | 98두19841, 92누4710, 93누23930, 92누15352, 96누341, 85누92, 91누7668, 2000두3443 | 실지거래가액 확인 불가, 무신고 | 맞다 |
| pit96 `transferDate = none` | 96누5810, 84누395, 85누92, 2000두3443 | 판결문에서 양도일을 찾지 못했다. 깨지는 값은 인용 판례·법령의 날짜였다 | 못 정함 |
| pit98 `lastDue = none` | 2013두2037 | 정할 수 없다고 보인다 | 맞다 |
| pit_onehouse `others = []`·정확한 목록 | 90구6905, 98두3051, 93누10163 외 | "그 밖의 주택 없음" 등 인용 | 인용문만 확인. 원문 전체에서 빠진 주택이 있는지는 못 봄 |
| pit_onehouse `transfer = none` | 2004두14960, 2004두10869 | §3 | 결론 유지 |
| tort766 `basis = .other` | 2025다216025-2, 2020다236848-2 | `ShortRunOut`은 `.tort`만 요구하므로 불법행위가 아닌 값은 모두 같은 결론. 회사의 청구라 `directorThirdParty`(제3자 청구)는 아니다 | 맞다 |
| traffic3 `disobeyedSigns = []` | 2015도3107 | 금지 표지가 설치되지 않았다는 것이 판결이다 | 맞다 |
| traffic3 `policies`·`art4Policy`, wage36 `listed = none` | 2008도2092, 2018도2720, 2005도4462 | 인용문 수준에서 다른 값을 찾지 못했다 | 문제 없음(원문 전체 대조는 안 함) |
| 법령 번호 `none`(cit52·dui44·farm69·gift45·inh13·pit96·pit98·pit_onehouse) | 다수 | 아래 | 결론을 뒤집는 값 없음 |

법령 번호를 넣었을 때 깨진 20항목은 모두 그 필드에 맞지 않는 번호나 날짜였다(시행령 필드에 법률 번호, "개정**된**" 법의 번호,
판결 선고일 등). dui44의 `actDate = none`은 어떤 값을 넣어도 깨지지 않았다.

## 3. 대장이 비웠지만 판결문이 값을 말하는 곳

| 쟁점 | 대장 | 판결문 | 채워 보면 |
|---|---|---|---|
| cit52 2008두8994-1 `lawBefore` | `none` ("해당 표기가 없다") | "구 법인세법(1998. 12. 28. 법률 제5581호로 전면 개정되기 전의 것) 제20조" | `some 5581`로 `Denied` 유지. 주석이 사실과 다르다 |
| pit_onehouse 2004두10869 `transfer` | `none` | 원심 2004누662: 2002. 2. 4. 양도 | `some 20020204`: `simp`에 `Holding.heldAt`를 더하면 `Single` 유지 |
| gift2 2013두25177 `deficit` | `none` | "결손금이 없는 법인" | `some 0`: 모순을 닫는 줄만 고치면 `¬ Holds` 유지 |

참고: pit_onehouse 2004두14960도 `transfer = none`이다. 양도일은 찾지 못했다. 임의의 날짜(2002. 1. 1.)를 넣어도 같은 보정으로
`¬ OneHouse`가 선다. `transfer`·`deficit` 세 건은 `consistent`의 `model`까지 같은 값으로 바꿔 사례 파일 전체가 컴파일됐다.

## 4. 의심: cit52의 `.other` 유형

`.other`의 요건은 `benefitConferred` 하나라서 다른 유형의 요건(저가·고가, 시가 등)을 거치지 않는다.
결론은 모두 판결과 같고, 반대 결론은 세우지 않았다.

- 2016두54213-1: 인용문이 일괄 **매도**다. `.transfer`(저가 양도)일 수 있다.
- 95누18697-1: 인용문이 영업권 **이전**이다. 신주 발행과 묶인 거래라 `.other`도 가능하다.
- 92누114-1(변제충당), 89누4772-1(회계처리로 만든 변제): `.nonCollection`일 수 있다.
- 2006두11224-1·2006두19037-2(예금 담보), 2006두125-1(연대보증): `.other`가 자연스럽다.

어느 호를 적용했는지는 원문 전체로 확정하지 않았다. 사람이 정할 일이다.

## 5. 못 본 것

- 증명이 기대는 거짓·`¬` 가정 338건의 원문 대조. 이번 과제의 대상(`.other`·`none`·빈 값) 밖이라 뒤로 뒀고 하지 못했다.
- 목록 값(`others`, `spells`, `policies`)에 빠진 원소가 있는지 원문 전체로 대조하는 일.
- 부분 증명(`partial`)은 따로 가려 보지 않았다.

## 6. 후속 확인 (§4의 의심과 §5의 첫 항목)

### 6.1 cit52 `form = .other` 7건: 모두 맞음

대법원 판결 원문 전체를 읽었다(2016두54213·2006두125·2006두19037은 하급심 원문도). 7건 모두 법원이 **제9호**(그 밖의 이익 분여)를 적용했다고 직접 말한다.
규칙의 `.other`가 제9호이므로 분류가 맞다. **§4의 의심은 철회한다.** 내려야 할 증명은 없다.

| 쟁점 | 판정 | 적용 호를 말하는 문장 |
|---|---|---|
| 2016두54213-1 | 맞음 | "구 법인세법 시행령 제88조 제1항 제9호가 정한 부당행위계산 부인의 대상이 된다고 판단하였다"(원심 판단을 수긍) |
| 92누114-1 | 맞음 | "법인세법시행령 제46조 제2항 제9호 소정의 이익분여행위로서" |
| 89누4772-1 | 맞음 | "법인세법시행령 제46조 제2항 제9호에 해당한다" |
| 2006두11224-1 | 맞음 | "제88조 제1항 제9호 소정의 ‘이익 분여’에 해당한다고 판단하였는바 … 원심판단은 정당하고" |
| 2006두125-1 | 맞음 | "법 시행령 제88조 제9호 소정의 부당행위계산 부인의 대상에 해당한다" |
| 2006두19037-2 | 맞음 | "제46조 제2항 제9호와 … 제88조 제1항 제9호 소정의 ‘이익 분여’에 해당한다고 판단하였는바"(수긍) |
| 95누18697-1 | 맞음 | "제46조 제2항 제9호에 정한 이익분여행위로서"(원심 판단을 수긍) |

하급심의 호 표기는 일부 다르다. 2006두125의 원심(서울고법 2004누13730)은 "제88조 제1항 제2호 또는 제9호"라고 했고,
2006두19037의 원심(2005누26535)은 제9호가 제6호를 준용하는 것으로 적었다. 두 건 모두 대법원은 제9호라고 하므로
판정은 그대로다. 2016두54213의 원심·1심에는 호 번호가 없다.

### 6.2 거짓·`¬` 가정 338건의 표본 60건

**모집단 338건을 되살렸다.** 증명이 실제로 기대는(가정을 `True`로 바꾸면 컴파일이 깨지는) 가정 가운데
타입이 `^¬ w\.` 또는 `= (some )?false\b`에 맞고 `other`, `= none`, `[]`를 포함하지 않는 것이다.
합계가 338이고, §1 표의 39개 영역별 필드 수와 불일치가 0건이다.

- 추출: (영역, 쟁점 id, kind, 필드명) 순으로 정렬하고 Python `random.Random(20261225).sample(목록, 60)`.
- 대조 범위: 인용 문장이 있는 판결의 원문 **전체**(판시사항부터 끝까지, 57개 파일)를 읽었다.
  같은 사건의 다른 심급 원문은 인용이 거기 있지 않으면 읽지 않았다.
- "말함"은 그 부정을 같은 뜻의 말로 적은 것이다("인정할 증거가 없다"처럼 증명 부족으로 배척한 것 포함).
  "따라 나옴"은 판결문의 다른 사실과 합쳐야 하는 것, "침묵"은 그 사실을 다룬 문장이 없는 것이다.

아래 추정은 표본 60건만 읽었을 때의 것이다. 338건을 모두 읽은 실제 수는 §6.4에 있다.

| 유형 | 표본 60 | 338건 추정 | 95% 구간 |
|---|---|---|---|
| 판결문이 그 부정을 말함 | 55 | 310 | 279–327 |
| 다른 사실에서 따라 나옴 | 3 | 17 | 5–44 |
| 말이 없음(침묵) | 2 | 11 | 2–36 |
| 판결문과 어긋남 | 0 | 0 | 0–18 |
| 원문을 못 엶(못 봄) | 0 | 0 | – |

구간은 비복원추출(N=338, n=60)의 초기하분포 정확 구간이다. 유형별로 따로 계산했다.
분류는 한 사람이 한 번 한 것이고 구간은 분류 오차를 반영하지 않는다.

**어긋남 목록: 없음** (표본 60건 안에서).

말함이 아닌 5건:

- #3 2010두27189-1 `¬ specialRepresentative`(특별대리인이 선임됨): 판결문은 "특별대리인에 의하여 행하지 아니한 이상"이라고만 한다. 따라 나옴.
- #36 98두8827-1 `¬ filingConfirmed`: 인용은 취득 실지가액을 소송에서 인정할 증거가 없다는 말이다. 신고 때 취득가액을 기준시가로 냈다는 사실과 합치면 나온다. 따라 나옴.
- #59 2017두47847-1 `¬ directFromIssuer`: 하나은행이 전부 취득해 메리츠증권에 팔고 원고가 메리츠증권에서 샀다는 사실에서 나온다. 따라 나옴.
- #33 92누18191-1 `rebuilt = false`: 재건축·신축을 다룬 문장이 없다. 침묵.
- #53 2013두15224-4 `¬ closed`(휴업·폐업 법인): 그 법인의 휴업·폐업 여부를 말한 문장이 없다. 결론이 전제할 뿐이다. 침묵.

표본 목록:

| # | 영역 | 쟁점 | 가정 | 유형 |
|---|---|---|---|---|
| 1 | inh13 | 2003두9886-3 | `owed = false` | 말함 |
| 2 | cit52 | 2017두44084-1 | `¬ rational` | 말함 |
| 3 | gift2 | 2010두27189-1 | `¬ specialRepresentative` | 따라 나옴 |
| 4 | copyright | 2009다4343-4 | `¬ serverStorageProven` | 말함 |
| 5 | gift35 | 92누5546-1 | `¬ closeFriend` | 말함 |
| 6 | copyright | 2009다4343-3 | `¬ serverStorageProven` | 말함 |
| 7 | traffic3 | 87도2171-1 | `¬ unavoidable` | 말함 |
| 8 | cit52 | 2008두8994-1 | `¬ rational` | 말함 |
| 9 | gift45 | 2013두13655-2 | `¬ avoidance` | 말함 |
| 10 | pit_onehouse | 98두7404-1 | `¬ specialApplies { owner := .family, how := .inherited, acqu…` | 말함 |
| 11 | farm69 | 2013두9410-1 | `¬ zonedByProject` | 말함 |
| 12 | traffic3 | 2025도14445-1 | `¬ unavoidable` | 말함 |
| 13 | cit19 | 2002두2673-1 | `owes = some false` | 말함 |
| 14 | inh60 | 2011두9140-1 | `¬ suppApplied` | 말함 |
| 15 | ltx106 | 98두3464-1 | `cultivated = some false` | 말함 |
| 16 | inh13 | 83누145-2 | `owed = false` | 말함 |
| 17 | cit52 | 2019두38472-1 | `¬ rational` | 말함 |
| 18 | dui44 | 92도3402-1 | `¬ safetyNeed` | 말함 |
| 19 | prop107 | 2004두8767-2 | `trustRegistered = some false` | 말함 |
| 20 | copyright | 2012다109798-1 | `¬ trusteeLicenseSucceeded` | 말함 |
| 21 | tort766 | 92다2011-1 | `¬ waived` | 말함 |
| 22 | copyright | 2013다58460-1 | `¬ contributionsInseparable` | 말함 |
| 23 | gift2 | 2017두57899-1 | `¬ resellPurpose` | 말함 |
| 24 | inh13 | 2003두9886-4 | `¬ principalInsolvent` | 말함 |
| 25 | gift45 | 2011두181-1 | `¬ avoidance` | 말함 |
| 26 | lease3 | 99다59306-1 | `¬ denialBarred` | 말함 |
| 27 | copyright | 2011다101148-5 | `¬ riskOfMisperception` | 말함 |
| 28 | pit127 | 2008두9959-2 | `¬ netPaymentProven` | 말함 |
| 29 | cit19 | 87누737-1 | `¬ unrelatedGuarantee` | 말함 |
| 30 | prop107 | 2012두26852-1 | `trustRegistered = some false` | 말함 |
| 31 | copyright | 2009다80637-3 | `¬ postingAwarenessApparent` | 말함 |
| 32 | pit127 | 2006두7904-3 | `paid = some false` | 말함 |
| 33 | pit_onehouse | 92누18191-1 | `rebuilt = false` | 침묵 |
| 34 | gift2 | 2022두42228-1 | `¬ returnedToDonor` | 말함 |
| 35 | pit88 | 83누119-1 | `¬ paidNearlyAll` | 말함 |
| 36 | pit96 | 98두8827-1 | `¬ filingConfirmed` | 따라 나옴 |
| 37 | pit96 | 88누6559-1 | `¬ filingConfirmed` | 말함 |
| 38 | gift35 | 2012두20915-1 | `¬ noJustification` | 말함 |
| 39 | copyright | 2009다5643-3 | `¬ infringementEasilyKnown` | 말함 |
| 40 | cit19 | 2002두2673-1 | `paid = some false` | 말함 |
| 41 | pit20 | 2012두23853-1 | `¬ silvicultureBusiness` | 말함 |
| 42 | cit52 | 2006두19037-2 | `¬ rational` | 말함 |
| 43 | cit52 | 2003두13267-1 | `¬ noYield` | 말함 |
| 44 | gift44 | 91누6115-1 | `¬ sourceExplained` | 말함 |
| 45 | pit_onehouse | 2022누49221-1 | `¬ dwelling {배우자 소유 건물}` | 말함 |
| 46 | gift38 | 2014두37924-1 | `¬ related` | 말함 |
| 47 | dui44 | 2004도8404-1 | `¬ custodyLawful` | 말함 |
| 48 | pit96 | 92누15352-1 | `¬ filingConfirmed` | 말함 |
| 49 | cit67 | 87누1238-1 | `performed = some false` | 말함 |
| 50 | gift45 | 2010두24104-1 | `¬ avoidance` | 말함 |
| 51 | gift35 | 77누223-1 | `¬ grosslyLow` | 말함 |
| 52 | cit93 | 2017두33008-1 | `¬ obligedToPass` | 말함 |
| 53 | gift2 | 2013두15224-4 | `¬ closed` | 침묵 |
| 54 | copyright | 2002다66946-1 | `¬ holderLicense` | 말함 |
| 55 | cit52 | 2006두11224-1 | `¬ rational` | 말함 |
| 56 | prop107 | 2023두37315-1 | `¬ publicFacility` | 말함 |
| 57 | pit88 | 95누5653-1 | `excessSettled = false` | 말함 |
| 58 | cit52 | 2001구419-1 | `¬ rational` | 말함 |
| 59 | gift2 | 2017두47847-1 | `¬ directFromIssuer` | 따라 나옴 |
| 60 | ltx106 | 2013두10687-1 | `¬ saleAfterLease` | 말함 |

#58(2001구419)은 1심 판결이다. 항소심(서울고법 2001누13296)의 결과는 판례 자료에 그 파일이 없어 확인하지 못했다.

### 6.3 남은 278건 (이어 읽기)

모집단 338건을 다시 만들었다(빌드 없이 사건 파일의 증명 본문에서 참조되는 가정을 고름). §1의 영역별 필드 수와 불일치가 없고,
시드 `20261225`의 표본 60건이 같은 순서로 60/60 재현된다. 나머지 278건을 그 정렬 순서에서
Python `random.Random(20261226).shuffle`로 섞었다. 아래 순서대로 앞에서부터 읽는다. "판정" 열은 읽은 뒤에 더했다(집계는 §6.4).

| # | 영역 | 쟁점 | 필드 | 판정 |
|---|---|---|---|---|
| 1 | defamation | 2006도4407-1 | a1 `¬ spreadLikely` | 말함 |
| 2 | copyright | 2004다10756-2 | a1 `¬ specialGrantRecognized` | 말함 |
| 3 | inh13 | 2005두5604-3 | a1 `¬ principalInsolvent` | 말함 |
| 4 | gift44 | 2010두27189-1 | f6 `specialAgent = false` | 따라 나옴 |
| 5 | cit19 | 2003두6870-1 | f2 `claimExisted = some false` | 말함 |
| 6 | cit34 | 2013두17534-2 | a1 `¬ listedGuarantee` | 말함 |
| 7 | cit67 | 2000두3726-1 | a2 `¬ retained` | 말함 |
| 8 | pit98 | 84누182-1 | f3 `acquisition = false` | 말함 |
| 9 | copyright | 2009도6256-2 | f2 `¬ accusedUsedDirectly` | 말함 |
| 10 | copyright | 2012도10786-1 | a1 `¬ onlyIncidentalInclusion` | 말함 |
| 11 | pit127 | 87누407-1 | a1 `¬ voluntaryPayment` | 말함 |
| 12 | gift45 | 90누5450-1 | a2 `¬ giftTaxAvoidance` | 말함 |
| 13 | gift45 | 95누13531-1 | f5 `consent = some false` | 말함 |
| 14 | gift45 | 2017두31460-1 | a1 `¬ ownerDiffers` | 말함 |
| 15 | cit34 | 2002두7227-1 | f2 `booked = false` | 말함 |
| 16 | gift2 | 2017두47847-1 | a1 `¬ resellPurpose` | 말함 |
| 17 | defamation | 99도4579-1 | a1 `¬ spreadLikely` | 말함 |
| 18 | cit52 | 92누114-1 | a3 `¬ rational` | 말함 |
| 19 | gift2 | 2017두57899-1 | f2 `¬ directFromIssuer` | 말함 |
| 20 | copyright | 2001도4100-1 | f1 `¬ holderLicense` | 말함 |
| 21 | cit67 | 2000두3726-1 | a1 `¬ nominalDebt` | 말함 |
| 22 | dui44 | 2013도8481-1 | a1 `¬ custodyLawful` | 말함 |
| 23 | gift45 | 2004두7733-2 | a1 `¬ giftTaxAvoidance` | 말함 |
| 24 | pit20 | 2006두12692-1 | a1 `¬ beyondPerformanceLoss` | 말함 |
| 25 | traffic3 | 2011도3970-1 | a1 `¬ signalViolated` | 말함 |
| 26 | wage36 | 2015도15317-2 | a1 `¬ dismissalEffective` | 말함 |
| 27 | dui44 | 2001도5987-1 | a1 `¬ suspicion` | 말함 |
| 28 | copyright | 2009다4343-4 | a3 `¬ postingAwarenessApparent` | 말함 |
| 29 | gift35 | 91누7088-2 | a1 `¬ closeFriend` | 말함 |
| 30 | cit52 | 2000구4667-2 | a3 `¬ rational` | 말함 |
| 31 | cit52 | 2002두11479-2 | a3 `¬ rational` | 말함 |
| 32 | pit96 | 98두3532-1 | a1 `¬ filingConfirmed` | 말함 |
| 33 | gift2 | 2018두33449-1 | f2 `¬ directFromIssuer` | 말함 |
| 34 | dui44 | 2016도16121-1 | a1 `¬ suspicion` | 말함 |
| 35 | dui44 | 2013도8481-2 | a1 `¬ refusalClear` | 말함 |
| 36 | pit98 | 2001두4511-3 | a1 `¬ unfinished` | 말함 |
| 37 | gift44 | 2004두8958-1 | a1 `¬ ownMeans` | 말함 |
| 38 | inh13 | 2008두13569-1 | a1 `owed = false` | 말함 |
| 39 | wage36 | 2015도15317-1 | a1 `¬ dismissalEffective` | 말함 |
| 40 | gift48 | 2011두12580-1 | f1 `used = some false` | 말함 |
| 41 | pit96 | 90누103-1 | f1 `docsByFinalDeadline = false` | 말함 |
| 42 | cit52 | 2002두7005-1 | a1 `¬ rational` | 말함 |
| 43 | inh60 | 2025두32147-2 | a1 `∀ e, e ∈ evidence → e.kind = .sale → e.own = false` | 말함 |
| 44 | dui44 | 94도2172-1 | a1 `¬ safetyNeed` | 말함 |
| 45 | copyright | 2023다290386-1 | f4 `¬ holderLicense` | 말함 |
| 46 | cit52 | 2006두15530-2 | a4 `¬ rational` | 말함 |
| 47 | pit_onehouse | 95누10150-1 | f4 `rebuilt = false` | 침묵 |
| 48 | gift45 | 89누7443-1 | a2 `¬ avoidance` | 말함 |
| 49 | cit67 | 90누7289-2 | f1 `performed = some false` | 말함 |
| 50 | gift45 | 2004두7733-1 | a1 `¬ avoidance` | 말함 |
| 51 | pit127 | 2016두841-1 | a1 `¬ membersComprehensivelyLiable` | 말함 |
| 52 | gift2 | 98두15177-1 | a1 `¬ presumptionRebutted` | 말함 |
| 53 | gift35 | 90누837-1 | a1 `¬ closeFriend` | 말함 |
| 54 | pit98 | 83누729-2 | f1 `acquisition = false` | 말함 |
| 55 | pit98 | 89누4130-1 | f3 `acquisition = false` | 말함 |
| 56 | inh60 | 2014두14228-1 | a1 `¬ suppApplied` | 말함 |
| 57 | inh60 | 96누4411-1 | a1 `¬ suppApplied` | 말함 |
| 58 | gift2 | 96누3272-2 | a1 `¬ presumptionRebutted` | 말함 |
| 59 | wage36 | 2020노1052-1 | f4 `paidWithin14 = some false` | 말함 |
| 60 | defamation | 99도3048-1 | a1 `¬ circulable` | 말함 |
| 61 | dui44 | 99도5210-1 | a2 `¬ unableToBlow` | 말함 |
| 62 | gift48 | 2021두54293-1 | f1 `soldDirectlyDonated = some false` | 말함 |
| 63 | pit96 | 90누10315-1 | a2 `¬ filingConfirmed` | 말함 |
| 64 | inh60 | 2010두26988-2 | a1 `¬ suppApplied` | 말함 |
| 65 | traffic3 | 90도2420-1 | a1 `¬ directCause .centerline` | 말함 |
| 66 | pit88 | 84누533-1 | a1 `¬ paidNearlyAll` | 말함 |
| 67 | traffic3 | 2025도1049-2 | a1 `¬ directCause .speeding` | 말함 |
| 68 | copyright | 2012도10777-1 | a1 `¬ onlyIncidentalInclusion` | 말함 |
| 69 | inh13 | 2005두5604-4 | f2 `owed = false` | 말함 |
| 70 | gift48 | 2011두12580-1 | a1 `¬ specialCircumstance` | 말함 |
| 71 | prop107 | 2004두8767-1 | f3 `trustRegistered = some false` | 말함 |
| 72 | dui44 | 99도2127-1 | a1 `¬ openToPublic` | 말함 |
| 73 | pit96 | 93누23930-1 | a1 `¬ filingConfirmed` | 따라 나옴 |
| 74 | copyright | 2001다60682-1 | f4 `¬ holderLicense` | 말함 |
| 75 | pit96 | 93누2360-1 | a1 `¬ filingConfirmed` | 말함 |
| 76 | gift45 | 2014두786-1 | a1 `¬ avoidance` | 말함 |
| 77 | gift38 | 2021두44951-1 | f4 `acquiredFromIssuer = some false` | 말함 |
| 78 | cit52 | 2004누2804-1 | a2 `¬ rational` | 말함 |
| 79 | gift45 | 78누396-1 | a1 `¬ statutoryTrust` | 말함 |
| 80 | pit94 | 98두20018-3 | a1 `¬ reachedBuildingStage` | 말함 |
| 81 | cit93 | 2017두33008-1 | a3 `¬ nominalLacksControl` | 말함 |
| 82 | cit93 | 2015두1984-1 | f4 `marketTrade = some false` | 따라 나옴 |
| 83 | cit28 | 2013두12324-1 | a2 `¬ directlyUsed` | 말함 |
| 84 | gift48 | 90누1062-2 | f1 `performed = some false` | 말함 |
| 85 | cit52 | 2007두16561-1 | f2 `claimHeld = false` | 말함(파기된 원심 인정, §6.4) |
| 86 | traffic3 | 84도2923-1 | a1 `¬ directCause .centerline` | 말함 |
| 87 | gift2 | 2020두53224-1 | a1 `¬ relatedToMajor` | 말함 |
| 88 | copyright | 2009다5643-3 | a2 `¬ postingAwarenessApparent` | 말함 |
| 89 | inh13 | 2008두13569-2 | a1 `¬ sideDeal` | 말함 |
| 90 | copyright | 2016다271608-2 | a1 `¬ manageControlFeasible` | 말함 |
| 91 | gift45 | 87누512-3 | a1 `¬ ownerDiffers` | 말함 |
| 92 | pit98 | 99두2550-1 | a1 `¬ unfinished` | 말함 |
| 93 | tort766 | 2004다33469-1 | a4 `¬ waived` | 말함 |
| 94 | tort766 | 2008다88832-1 | a2 `¬ obstructed ∧ ¬ grosslyUnfair ∧ ∀ d, ¬ barLiftedO` | 말함 |
| 95 | cit52 | 2008두8994-2 | a1 `¬ benefitToRelated` | 말함 |
| 96 | inh60 | 2008두4770-1 | a2 `¬ reasonableTrade` | 말함 |
| 97 | inh13 | 97누20335-1 | a1 `¬ usageUnclear` | 말함 |
| 98 | gift2 | 2018두33449-1 | a1 `¬ resellPurpose` | 말함 |
| 99 | cit40 | 89누6426-1 | f4 `disp = false` | 말함 |
| 100 | pit20 | 2002두3942-1 | a1 `¬ beyondPerformanceLoss` | 말함 |
| 101 | cit41 | 2006두18270-1 | f3 `pvDiscountBooked = false` | 말함 |
| 102 | cit52 | 92누6211-1 | a2 `¬ rational` | 말함 |
| 103 | cit52 | 92누9012-1 | a4 `¬ rational` | 말함 |
| 104 | cit52 | 2006두125-1 | a3 `¬ rational` | 말함 |
| 105 | cit93 | 2005두8641-1 | a1 `¬ secretInfo` | 말함 |
| 106 | pit_onehouse | 2008두2736-3 | a2 `¬ transitional` | 말함 |
| 107 | pit_onehouse | 2008두2736-2 | a2 `¬ transitional` | 말함 |
| 108 | cit52 | 2016두54213-1 | a2 `¬ rational` | 말함 |
| 109 | pit_onehouse | 92누14601-1 | a1 `rebuilt = false` | 말함 |
| 110 | gift2 | 2013두25177-1 | a1 `¬ closed` | 침묵 |
| 111 | pit96 | 96누5810-3 | a1 `¬ filingConfirmed` | 말함 |
| 112 | pit20 | 2011두6493-1 | a1 `¬ silvicultureBusiness` | 말함 |
| 113 | pit_onehouse | 95누4599-2 | f4 `subject = .house ∧ rebuilt = false` | 침묵 |
| 114 | pit20 | 2012두3446-1 | a1 `¬ rootedInPropertyContract` | 말함 |
| 115 | ltx106 | 2011두5551-1 | f2 `housingPlanApproved = some false` | 말함 |
| 116 | gift45 | 86누82-1 | f5 `consent = some false` | 말함 |
| 117 | cit52 | 2019두38472-2 | a4 `¬ rational` | 말함 |
| 118 | pit20 | 2006두4967-1 | f1 `laborProvided = some false` | 따라 나옴 |
| 119 | pit98 | 2013두2037-1 | a1 `¬ nearlyPaid 20000411` | 말함 |
| 120 | pit_onehouse | 2022누49221-1 | a2 `¬ dwelling { kind := .building, owner := .spouse, ` | 말함 |
| 121 | traffic3 | 2011도3970-1 | f2 `ranRed = false` | 말함 |
| 122 | gift45 | 2004두13936-1 | a1 `¬ avoidance` | 말함 |
| 123 | copyright | 2010다87474-1 | a1 `¬ litigationTrustNeeded` | 말함 |
| 124 | gift48 | 90누1062-2 | a1 `¬ delayForLegalReason` | 말함 |
| 125 | cit28 | 2013두12324-1 | a4 `¬ blocksPurpose` | 말함 |
| 126 | gift38 | 2022두62208-1 | a1 `¬ sellerUnderwriter` | 말함 |
| 127 | gift45 | 85누363-1 | f3 `consent = some false` | 말함 |
| 128 | cit28 | 97누1280-1 | a1 `¬ directlyUsed` | 말함 |
| 129 | wage36 | 2006도7329-1 | a1 `¬ worker` | 말함 |
| 130 | pit96 | 2000두3443-1 | a1 `¬ filingConfirmed` | 말함 |
| 131 | cit52 | 95누18697-1 | a2 `¬ rational` | 말함 |
| 132 | copyright | 2004다10756-1 | a1 `¬ specialGrantRecognized` | 말함 |
| 133 | copyright | 2005도872-4 | f5 `¬ holderLicense` | 말함 |
| 134 | copyright | 2009다52304-1 | f2 `¬ holderLicense` | 말함 |
| 135 | gift38 | 2020두53224-1 | a1 `¬ majorHolderRelated` | 말함 |
| 136 | pit94 | 2007두4490-1 | a1 `¬ sameAsShare` | 말함 |
| 137 | copyright | 2016도15974-1 | f2 `¬ holderLicense` | 말함 |
| 138 | cit52 | 2007두4049-2 | a4 `¬ rational` | 말함 |
| 139 | cit52 | 2001두7268-1 | a3 `¬ rational` | 말함 |
| 140 | pit96 | 95누6090-1 | a1 `¬ filingConfirmed` | 말함 |
| 141 | inh60 | 2025두32147-2 | f8 `∃ e, e ∈ evidence ∧ e.kind = .sale ∧ e.own = false` | 말함 |
| 142 | cit93 | 2022두33507-1 | a1 `contingentPrice = some false` | 말함 |
| 143 | dui44 | 2002도6632-1 | a1 `¬ suspicion` | 말함 |
| 144 | copyright | 2023다300443-1 | f4 `¬ holderLicense` | 말함 |
| 145 | traffic3 | 2013도10958-1 | a1 `¬ signalViolated` | 말함 |
| 146 | ltx106 | 2000두9854-1 | a1 `¬ completed` | 말함 |
| 147 | copyright | 2005다74894-3 | a1 `¬ specialGrantRecognized` | 말함 |
| 148 | pit88 | 83누48-1 | a1 `¬ paidNearlyAll` | 말함 |
| 149 | gift44 | 2004두8958-1 | a3 `¬ sourceExplained` | 말함 |
| 150 | defamation | 2016도21547-1 | a1 `¬ spreadLikely` | 말함 |
| 151 | gift44 | 91누6115-1 | a1 `¬ ownMeans` | 말함 |
| 152 | cit52 | 2000구4667-1 | a3 `¬ rational` | 말함 |
| 153 | pit96 | 90누8558-2 | a1 `¬ filingConfirmed` | 말함 |
| 154 | gift2 | 95누18383-1 | a1 `¬ graveBetrayal` | 말함 |
| 155 | copyright | 2015다1017-2 | a1 `¬ ramCopyHasOwnEconomicValue` | 말함 |
| 156 | inh60 | 2025두32147-2 | a2 `∀ e, e ∈ evidence → e.kind = .sale → e.own = false` | 따라 나옴(경계, §6.4) |
| 157 | cit52 | 2004두5904-1 | a4 `¬ rational` | 말함 |
| 158 | cit67 | 2024두37008-1 | a1 `¬ exchangeGain` | 말함 |
| 159 | dui44 | 99도2899-1 | a1 `¬ suspicion` | 말함 |
| 160 | gift2 | 2013두13266-2 | a1 `¬ closed` | 침묵 |
| 161 | pit_onehouse | 2008두2736-1 | a2 `¬ transitional` | 말함 |
| 162 | traffic3 | 84도473-1 | a1 `¬ explicit ({ who := .victim, stage := .beforeIndi` | 말함 |
| 163 | dui44 | 2002도4220-1 | a2 `¬ unableToBlow` | 말함 |
| 164 | gift45 | 87누512-2 | f1 `consent = some false` | 말함 |
| 165 | pit88 | 2012두10710-1 | f3 `returnedPromptly = false` | 말함 |
| 166 | pit96 | 90누2666-2 | a1 `¬ filingConfirmed` | 말함 |
| 167 | traffic3 | 2004도4693-1 | f6 `ranRed = false` | 말함 |
| 168 | cit93 | 97누4005-1 | f5 `swCustomMade = some false` | 말함 |
| 169 | cit25 | 80누289-1 | f2 `sameAssetRelayed = some false` | 말함 |
| 170 | cit52 | 2001두7268-2 | a2 `¬ rational` | 말함 |
| 171 | tort766 | 2011다54709-1 | a3 `¬ obstructed ∧ ¬ grosslyUnfair ∧ ∀ d, ¬ barLiftedO` | 침묵(경계, §6.4) |
| 172 | tort766 | 2004다33469-1 | a2 `¬ obstructed ∧ ∀ d, ¬ barLiftedOn d` | 말함 |
| 173 | traffic3 | 98도832-2 | a1 `¬ directCause .centerline` | 말함 |
| 174 | gift35 | 2004두9494-3 | a1 `¬ grosslyLow` | 말함 |
| 175 | gift44 | 96누1900-1 | a3 `¬ sourceExplained` | 말함 |
| 176 | gift45 | 91누1943-1 | f3 `consent = some false` | 말함 |
| 177 | farm69 | 90누639-1 | a1 `¬ farmingNeed` | 말함 |
| 178 | gift2 | 2020두53224-1 | f5 `¬ isMajorShareholder` | 따라 나옴 |
| 179 | cit52 | 89누4772-1 | a3 `¬ rational` | 말함 |
| 180 | copyright | 2009다80637-3 | a1 `¬ infringementEasilyKnown` | 말함 |
| 181 | pit127 | 2009두14439-1 | a1 `¬ noticeVoid` | 말함 |
| 182 | gift48 | 2011두25807-1 | a2 `¬ obstacleResolvable` | 말함 |
| 183 | cit67 | 84누81-1 | f1 `performed = some false` | 말함 |
| 184 | gift38 | 2017두57899-2 | a2 `¬ related` | 말함 |
| 185 | cit52 | 2016두39573-1 | a2 `¬ rational` | 말함 |
| 186 | pit127 | 2022두31112-1 | f3 `separateDecisionForLater = some false` | 말함 |
| 187 | dui44 | 2012도11162-1 | a1 `¬ custodyLawful` | 말함 |
| 188 | traffic3 | 2016도21034-2 | f1 `accusedDrove = false` | 말함 |
| 189 | pit_onehouse | 95누7383-1 | a1 `¬ appurtenant` | 말함 |
| 190 | traffic3 | 2010도3436-1 | f6 `onExpressway = false` | 말함 |
| 191 | inh13 | 2003두9886-5 | f2 `owed = false` | 말함 |
| 192 | traffic3 | 84도182-1 | a1 `¬ directCause .centerline` | 말함 |
| 193 | pit20 | 2011두6493-1 | a2 `¬ separateTradeObject` | 말함 |
| 194 | pit127 | 2016두865-1 | a1 `¬ membersComprehensivelyLiable` | 말함 |
| 195 | defamation | 2000도3045-1 | a1 `¬ reportExpected` | 말함 |
| 196 | wage36 | 97도1091-1 | f5 `extAgreed = some false` | 말함 |
| 197 | cit52 | 2004두6211-2 | a3 `¬ rational` | 말함 |
| 198 | pit20 | 2012두23853-1 | a2 `¬ separateTradeObject` | 말함 |
| 199 | cit52 | 2003두15249-1 | a1 `¬ benefitToRelated` | 말함 |
| 200 | gift45 | 91누6429-1 | a1 `¬ avoidance` | 말함 |
| 201 | copyright | 2009도6968-1 | f2 `¬ holderLicense` | 말함 |
| 202 | ltx106 | 2000두9854-1 | a2 `¬ haltJustified` | 말함 |
| 203 | cit93 | 97누4005-1 | f4 `swSourceCode = some false` | 말함 |
| 204 | pit96 | 91누4393-1 | a1 `¬ filingConfirmed` | 말함 |
| 205 | pit88 | 84누97-1 | f2 `excessSettled = false` | 말함 |
| 206 | prop107 | 93누22043-1 | a1 `¬ buyerPaidInFull` | 말함 |
| 207 | gift2 | 2014두40722-2 | a1 `¬ lenderRelated` | 말함 |
| 208 | copyright | 2001도4100-2 | f1 `¬ holderLicense` | 말함 |
| 209 | copyright | 2009다4343-4 | a2 `¬ infringementEasilyKnown` | 말함 |
| 210 | gift45 | 2011두8765-2 | f6 `assessedBeforeReturn = false` | 따라 나옴 |
| 211 | gift38 | 2022두62208-1 | f4 `acquiredFromIssuer = some false` | 말함 |
| 212 | gift35 | 86누318-2 | a1 `¬ closeFriend` | 말함 |
| 213 | inh60 | 2016두43411-1 | a2 `¬ reasonableTrade` | 말함 |
| 214 | lease3 | 89다카18648-1 | a2 `¬ denialBarred` | 말함 |
| 215 | pit_onehouse | 2004구단5150-1 | a1 `¬ dwelling { kind := .building, acquired := some 1` | 말함 |
| 216 | cit28 | 2013두12324-1 | a6 `¬ justified` | 말함 |
| 217 | gift35 | 88누2861-2 | a1 `¬ closeFriend` | 말함 |
| 218 | pit98 | 85누855-1 | f3 `acquisition = false` | 말함 |
| 219 | gift38 | 2021두44951-1 | a1 `¬ sellerUnderwriter` | 말함 |
| 220 | cit52 | 2007두5363-1 | a2 `¬ rational` | 말함 |
| 221 | gift45 | 88누10060-1 | a1 `¬ ownerDiffers` | 말함 |
| 222 | pit88 | 82누450-1 | a1 `¬ paidNearlyAll` | 말함 |
| 223 | cit93 | 2016두35854-1 | a3 `¬ excludedHolding` | 말함 |
| 224 | pit127 | 2011두8246-1 | f1 `paid = some false` | 말함 |
| 225 | traffic3 | 2004도4693-1 | a1 `¬ signalViolated` | 말함 |
| 226 | gift48 | 2011두25807-1 | f1 `used = some false` | 말함 |
| 227 | copyright | 2005다74894-3 | f1 `¬ holderLicense` | 말함 |
| 228 | inh13 | 89누3311-1 | a1 `¬ usageUnclear` | 말함 |
| 229 | gift2 | 2014두37924-2 | a1 `¬ lenderRelated` | 말함 |
| 230 | pit88 | 2014두44076-1 | a1 `¬ shamRescission` | 말함 |
| 231 | cit28 | 97누7219-1 | a1 `¬ directlyUsed` | 말함 |
| 232 | inh13 | 85누928-1 | f2 `owed = false` | 말함 |
| 233 | lease3 | 2001다48347-1 | a2 `¬ lessorAuthorized` | 말함 |
| 234 | cit93 | 97누4005-1 | f6 `swUsageBasedFee = some false` | 말함 |
| 235 | copyright | 2004다10756-1 | f4 `¬ holderLicense` | 말함 |
| 236 | cit52 | 2017두36045-1 | a1 `claimHeld = false` | 말함 |
| 237 | cit93 | 2018두38376-1 | a3 `¬ nominalLacksControl` | 말함 |
| 238 | pit96 | 97누2771-1 | a1 `¬ filingConfirmed` | 말함 |
| 239 | ltx106 | 2000두9847-1 | f1 `cultivated = some false` | 말함 |
| 240 | traffic3 | 98도832-1 | a1 `¬ unavoidable` | 말함 |
| 241 | gift44 | 96누1900-1 | a1 `¬ ownMeans` | 말함 |
| 242 | wage36 | 2020노1052-2 | f4 `paidWithin14 = some false` | 말함 |
| 243 | cit19 | 2003두6870-1 | a1 `¬ accountingAllows` | 말함 |
| 244 | pit_onehouse | 2007구단8273-1 | a1 `¬ dwelling { kind := .building }` | 말함 |
| 245 | cit19 | 83누4-2 | a1 `¬ revenueBusinessCost` | 말함 |
| 246 | cit19 | 2008두2330-1 | a1 `¬ accountingAllows` | 말함 |
| 247 | tort766 | 2011다54709-1 | a2 `¬ waived` | 말함 |
| 248 | copyright | 2006다21002-4 | a1 `¬ compilationRightTransferred` | 말함 |
| 249 | inh60 | 2007두10884-1 | a1 `¬ suppApplied` | 말함 |
| 250 | pit88 | 81누206-1 | a1 `¬ paidNearlyAll` | 말함 |
| 251 | cit52 | 2001두7268-2 | f4 `fixedTerm = false` | 말함 |
| 252 | traffic3 | 2013도10958-1 | f3 `ranRed = false` | 말함 |
| 253 | wage36 | 97도1091-1 | f4 `paidWithin14 = some false` | 말함 |
| 254 | cit52 | 2007두14978-1 | a2 `¬ rational` | 말함 |
| 255 | gift45 | 88누1028-1 | a1 `¬ avoidance` | 말함 |
| 256 | copyright | 2004다10756-2 | f4 `¬ holderLicense` | 말함 |
| 257 | defamation | 2010도7497-1 | a1 `¬ spreadLikely` | 말함 |
| 258 | tort766 | 2004다33469-1 | a3 `¬ grosslyUnfair` | 말함 |
| 259 | cit52 | 97누19229-1 | a2 `¬ rational` | 말함 |
| 260 | copyright | 2020도17863-2 | a1 `¬ holderLicense` | 말함 |
| 261 | wage36 | 2009도2357-3 | a1 `¬ owed` | 따라 나옴 |
| 262 | cit93 | 2016두35854-1 | a2 `¬ obligedToPass` | 따라 나옴 |
| 263 | pit96 | 88누6245-1 | a1 `¬ filingConfirmed` | 말함 |
| 264 | cit25 | 80누289-1 | f1 `recipientIsGov = some false` | 말함 |
| 265 | pit96 | 97누6629-1 | a1 `¬ filingConfirmed` | 말함 |
| 266 | pit88 | 98두7084-1 | f3 `returnedPromptly = false` | 말함 |
| 267 | pit_onehouse | 2004구단5945-1 | f7 `rebuilt = false` | 따라 나옴 |
| 268 | cit52 | 2002두7005-2 | a1 `¬ rational` | 말함 |
| 269 | pit127 | 2022두33507-1 | a1 `¬ contingentConsideration` | 말함 |
| 270 | cit67 | 93누1176-1 | f1 `performed = some false` | 말함 |
| 271 | dui44 | 96도1848-1 | a1 `¬ openToPublic` | 말함 |
| 272 | cit52 | 91누87-1 | a3 `¬ rational` | 말함 |
| 273 | pit88 | 83누717-1 | f2 `excessSettled = false` | 말함 |
| 274 | traffic3 | 85도384-1 | a1 `¬ directCause .centerline` | 말함 |
| 275 | gift45 | 90누1489-1 | a1 `¬ giftTaxAvoidance` | 말함 |
| 276 | pit96 | 92누7887-3 | a1 `¬ filingConfirmed` | 말함 |
| 277 | cit93 | 2018두38376-1 | a2 `¬ obligedToPass` | 말함 |
| 278 | copyright | 2011다101148-1 | a1 `¬ trusteeLicenseSucceeded` | 말함 |

### 6.4 이어 읽은 결과 (§6.3 순서 #1–278)

278건을 순서대로 모두 읽었다. 앞의 60건과 합치면 338건 전부다. 건너뛴 것은 없다. #1–173과 #174 이후는 다른 회차에 읽었다. 읽은 범위는 대장의 판결문(`source`·`lower_sources`)에서 인용문이 있는 문서의 【이 유】 이하다. 같은 판결문이 다시 나오면 앞에서 전문을 읽었으므로 인용문 앞뒤만 다시 봤다. 판단은 판결문 문장과 가정 이름(필요한 곳은 `Rules.lean`의 필드 설명)으로 했다. 규칙과 증명은 고치거나 빌드하지 않았다.

**어긋남으로 판정한 것 0건. 338건 가운데 가정 때문에 결론이 판결과 달라졌다고 볼 증명은 찾지 못했다.** 다만 판정이 갈릴 수 있는 2건(#156·#171)은 아래에 따로 적었다.

| 유형 | 섞은 목록 278건 | 앞 60건 | 합 338건 (실제 수) |
|---|---|---|---|
| 말함 | 263 | 55 | 318 |
| 따라 나옴 | 10 | 3 | 13 |
| 침묵 | 5 | 2 | 7 |
| 어긋남 | 0 | 0 | 0 |
| 못 봄 | 0 | 0 | 0 |

앞 60건(시드 20261225)과 섞은 목록 278건(시드 20261226)이 338건 전부이므로 추정이 아니라 센 수다. 어긋남은 0건이고, #156·#171을 둘 다 어긋남으로 보면 2건, 하나만 보면 1건이다.

따라 나옴·침묵 15건(섞은 목록에서). "결론이 달라지는가"는 필드 뜻과 판결문으로 판단한 것이고, 가정을 빼고 Lean으로 확인한 것은 아니다.

| # | 쟁점 | 가정 | 유형 | 그 가정이 없으면 결론이 달라질 수 있는가 |
|---|---|---|---|---|
| 4 | gift44 2010두27189-1 | f6 `specialAgent = false` | 따라 | 있다. 판결문은 친권자가 법정대리인으로서 한 행위라고 하고 "특별대리인에 의하여 행하지 아니한 이상 무효"라고만 한다. 특별대리인이 했다면 무효가 아니다. |
| 73 | pit96 93누23930-1 | a1 `¬ filingConfirmed` | 따라 | 있다(추정). 판결문은 실지양도가액을 확인할 증거가 없다고 할 뿐 신고 때 낸 증빙은 말하지 않는다. 신고 증빙으로 확인됐다면 실지거래가액을 쓸 여지가 생긴다. |
| 82 | cit93 2015두1984-1 | f4 `marketTrade = some false` | 따라 | 있다(추정). 판결문은 합병으로 이전됐다고 한다. 증권시장을 통한 양도라면 과세 여부와 평가 방법이 달라질 수 있다. |
| 47 | pit_onehouse 95누10150-1 | f4 `rebuilt = false` | 침묵 | 있다. 분양받은 사실만 있다. 재건축 주택이면 종전 주택의 기간을 더해 3년을 채울 수 있다. |
| 110 | gift2 2013두25177-1 | a1 `¬ closed` | 침묵 | 있다. 판결문은 결손금이 없는 법인이라고 할 뿐 휴업·폐업 여부는 말하지 않는다. 휴업·폐업 법인이면 특정법인 증여 규정의 대상이다. |
| 113 | pit_onehouse 95누4599-2 | f4 `rebuilt = false` | 침묵 | 규칙상 있다. 남편에게서 위자료로 받아 거주했다고만 한다(가정의 앞부분 `subject = .house`는 말함). |
| 118 | pit20 2006두4967-1 | f1 `laborProvided = some false` | 따라 | 있다(추정). 판결문은 "주주에 불과한 원고"라고 한다. 근로를 제공했다면 근로소득이 될 수 있다. |
| 156 | inh60 2025두32147-2 | a2 `∀ e ∈ evidence, e.kind = .sale → e.own = false` | 따라 | 없다(추정). 아래 참조. |
| 160 | gift2 2013두13266-2 | a1 `¬ closed` | 침묵 | 있다. #110과 같은 꼴이다. 휴업·폐업 법인이면 특정법인 증여 규정의 대상이다. |
| 171 | tort766 2011다54709-1 | a3 `¬ obstructed ∧ ¬ grosslyUnfair ∧ ∀ d, ¬ barLiftedOn d` | 침묵 | 없다(추정). 아래 참조. |
| 178 | gift2 2020두53224-1 | f5 `¬ isMajorShareholder` | 따라 | 있다. 수증자(원고)가 최대주주이면 `OutsideIndividualLimit`의 이 갈래에 들지 않는다. 판결문은 최대주주가 소외 1(인수 때)·소외 2(전환 때)라고 하므로 원고가 아님이 따라 나온다. |
| 210 | gift45 2011두8765-2 | f6 `assessedBeforeReturn = false` | 따라 | 있다. `Returned`가 이 가정을 요구한다. 결정이 반환 전이면 반환으로 증여세를 면하지 못한다. 결정일 2008. 1. 11.과 변경일 2007. 1. 31.의 선후에서 따라 나온다(원심의 처분 경위이고 대법원에서 다투어지지 않았다). |
| 261 | wage36 2009도2357-3 | a1 `¬ owed` | 따라 | 있다(추정). 판결문은 연월차휴가수당이 포괄임금에 들어 있다고 할 뿐 따로 지급할 의무가 없다고 쓰지 않는다. 이 쟁점 증명은 이 가정에 기댄다. |
| 262 | cit93 2016두35854-1 | a2 `¬ obligedToPass` | 따라 | 없다(추정). 판결문에 ‘이전할 의무’라는 말은 없지만 SICAV를 수익적 소유자로 인정한다. |
| 267 | pit_onehouse 2004구단5945-1 | f7 `rebuilt = false` | 따라 | 없다(추정). 원고는 있던 아파트를 샀다. 법원은 보유기간을 1999. 10. 9. 취득부터 세었고 통산할 종전 주택을 말하지 않는다. |

#184 gift38 2017두57899-2의 인용은 원심 판단이고 대법원이 수긍했다(대장의 `accepted`). 말함에 넣었다.

사람이 정할 것 2건:

- #156: 판결문은 원고가 2021. 11. 27. 이 사건 토지를 팔았다고 적는다. `Evidence`의 설명은 "판결문이 적은 매매·감정·수용·경매·공매 사실"이라, 글자대로면 `own = true`인 매매가 있다. 2014년 상속개시 때의 시가 자료가 아니라는 판단(평가기간)을 더해야 가정이 선다. 가액 자료만 `evidence`에 넣는 뜻이면 따라 나옴이고, 판결문의 모든 매매를 넣는 뜻이면 어긋남이다.
- #171: 원심은 "적어도 1990. 7. 12.부터는 … 객관적인 장애사유가 있었다고 볼 수 없"다고 했고 대법원이 수긍했다. 그전에 장애가 있었는지는 말하지 않아 침묵으로 두었다. `barLiftedOn` 설명("장애가 해소된 것으로 본 날을 적는다")에 따라 1990-07-12를 해소일로 본다면 `∀ d, ¬ barLiftedOn d`는 어긋남이다. 소 제기는 2009. 6. 5.이라 그래도 결론은 같을 것으로 보이지만 Lean으로 확인하지 않았다.

따로 표시: #85 cit52 2007두16561-1 f2 `claimHeld = some false`의 인용은 파기된 원심의 인정("구상금채권을 포기하였다고 보았음에도")이다. 대법원은 이 인정을 뒤집지 않고 "포기함으로써 이를 보유하고 있지 않다면"을 전제로 법리 오해를 지적해 파기했다. 위 표에서는 말함에 넣었다.

남은 것은 0건이다.
