# acq10 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/LocalTax/AcqBase/Rules.lean`, 어휘 목록: `docs/acq10/rules.json`. 사람 검토 전이다.

## 1. 옛 Bool·분류 입력이 무엇으로 바뀌었나

| 옛 입력(`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `date`(표기가 있으면 개정 시행일 전날로 바꾼 값, 없으면 선고일) | `lawBefore`, `decreeBefore`(판결문의 "제n호로 개정되기 전의 것"), `acqDate`(취득일). `lawOn`/`lawOff`/`decOn`/`decOff`가 공포번호 또는 취득일로 버전을 고른다. 선고일은 쓰지 않는다 | 원자 사실 + 규칙 |
| `kind`(method/scope) | 없앰. 목표 술어가 갈린다(`ActualBaseOk` 등 / `CostLawful` 등) | — |
| `acqType`(onerous/gratuitous/…) | `cause`(매매·교환·증여·기부·상속·합병·건축·지목변경·과점주주 등 취득 원인). 무상취득 여부는 `Gratuitous`가 끌어낸다(합병 = 무상은 [법리] 98두19193) | 원자 사실 + 규칙 |
| `proof`(자료 종류. 시행령 요건 충족까지 포함한 판단) | 자료가 있다는 사실(`judgmentKind`, `corpBooks`, `deed`, `fromState`, `imported`, `publicSale`, `reportFiled`, `reportVerified`)과 "그 자료로 사실상의 취득가격이 입증된다"는 판단(`judgmentProves`, `booksProve`, `deedProves`)으로 나눔. 화해·포기·인낙·의제자백 제외는 `JudgmentOk`가 시행령 버전으로 계산 | 원자 사실 + 평가적 원시 술어 + 규칙 |
| `simpleExchange` | `cause = exchange` ∧ `exchangeAppraised = false` → `SimpleExchange`([법리] 2013두11680) | 원자 사실 + 규칙 |
| `unfair` | `unfairIncomeTax`(2006~), `unfairCorpTax`(2009~), `unfairCalc`(2023~ 제10조의3 제2항) | 평가적 원시 술어 |
| `unverifiable` | `actualUnknown`, `hardToAppraise` | 평가적 원시 술어 |
| `basis` | `basis`(처분이 삼은 가액의 종류), `basisAmount` | 원자 사실 |
| `reported`, `standard`, `actual` | `reportedAmt`, `standardAmt`, `filed`, `dealReportPrice`, `basisAmount`. 비교는 `Para2Base`, `OffReport`, `Para6Floor`가 한다 | 원자 사실 + 규칙 |
| `noticedAtAcq`, `priceYear` | `thisYearNotice`(그 해 공시가격 고시일), `usedPriorYear`. 취득일과의 선후는 `StdYearOk`가 계산 | 원자 사실 + 규칙 |
| `item` | `costKind`(비용의 이름). 버전별 포함·제외는 `NamedIn`, `NamedOut` | 원자 사실 + 규칙 |
| `relation`(object/attached/necessary/otherObject/sale/unclear) | `ownPrice`, `paidAsPrice`, `procedureCost`, `necessaryPrep`, `attachedFacility`, `otherObject`, `forSale` | 평가적 원시 술어(법원의 판단을 전제로 받음) |
| `beforeAcq`, `included` | `costBeforeAcq`, `costInBase` | 원자 사실 |
| (옛 구조에 없던 것) | `byAgreement`(채무인수가 약정에 따른 것인가), `bookAsOfDeemed`(취득의제 당시 장부가액인가), `serviceNeeded`, `loanForAcq`, `equivIn`, `equivOut`, `forChange`, `oldDecreeDoc` | 앞 둘은 원자 사실, 나머지는 평가적 원시 술어 |

평가적 원시 술어는 21개다(`rules.json`의 `evaluative`). 사실에서 이것들로 환원하는 일반 법리는 판결문에 없어서 환원하지 않았다.

## 2. 결론 술어의 구조

- 본문과 제외 사유를 나눴다. `Para5`(제5항 본문 사유가 있다)와 `Para5Excluded`(괄호: 무상취득·교환·부당행위계산), `CostIn`과 `CostOut`.
  `CostLawful`의 "넣은 것이 맞다" 쪽은 본문만 요구한다(제외 사유가 없다는 것은 문장이 없으면 전제할 수 없으므로).
  시행령이 이름을 들어 뺀 비용(`NamedOut`)은 비용의 이름과 버전으로 정해지므로 2026-12-25 독립 검토에서 `CostLawful`(넣은 것)·
  `CostUnlawful`(뺀 것)이 `¬ NamedOut`을 요구하게 했다. 판단으로만 정해지는 제외 사유(`otherObject`·`forSale`·`equivOut`)와
  본문이 함께 성립하는 세계에서는 여전히 두 결론이 다 증명된다(cit52의 `Denied`/`Excepted`와 같은 한계).
  `¬ CostOut` 전체를 요구하면 2007두17373-1이 내려간다(`¬ forSale`을 말하는 문장이 없다).
- 과세표준의 종류는 2026-12-25에 고쳤다. `ActualBaseOk`·`DefaultBaseBarred`가 제5항 괄호의 제외와 단순교환을 빼지 않아 같은 세계에서
  반대 결론과 함께 성립했다. 괄호 문언("…를 제외한다")대로 제외를 앞세웠고, `not_actualOk_and_barred`·`not_defaultOk_and_barred`가 확인한다.
- "제5항 사유가 없다"(`¬ Para5 w`)는 여덟 사유 모두가 없다는 뜻이라 판결문의 사실만으로는 거의 증명되지 않는다.
  법원이 내세워진 사유 하나만 판단한 쟁점을 위해 요건 하나짜리 목표(`ActualBarredOn w .g`, `DefaultKeptOn w .g`, `CostBarredOn w .g`(§6 참조),
  `CostGrounded`, `CostOmitted`, `StdYearOk`, `StdYearBarred`)를 `weak_goals`에 두었다.
- `StdYearOk`는 시가표준액의 연도만 말하고 시가표준액을 쓰는 것 자체가 맞는지는 말하지 않아 약한 목표로 두었다.

## 3. 가져오지 않은 옛 보정

- 1973. 4. 1. 전 무상취득을 시기와 무관하게 제5항에서 빼던 것. 괄호가 생긴 법률 제2593호부터만 뺀다.
  (98두19193·2002두240의 법리 문장은 괄호가 있는 법을 적용한 것이다.)
- 거래신고는 했으나 "제5항 자료가 아닌 계약서 등"이면 막던 `otherEvidence` 분기. 새 규칙은 사유를 `Ground`로 열거할 뿐이다.
- 2006~2019년 조사·통보 가격을 막던 분기는 보정이 아니라 [법리] 2008두17783으로 다시 썼다(`OffReport`: 처분 금액 ≠ 신고가액, 2020. 1. 1. 전).
- 단순교환이면 판결문·법인장부 자료를 무효로 보던 분기도 [법리] 2013두11680의 `SimpleExchange`로 따로 두었다.
- "별개 물건·권리에 관한 비용"은 `relation = otherObject`를 입력으로 받아 뒤집던 것을, 판단 전제 `otherObject`([법리] 95누4155)로만 둔다.
- 판결문에 구법 표기도 취득일도 없을 때 선고일을 기준일로 쓰던 것(`versions.md` §6의 3번).
- 화해·인낙 판결문을 전 기간 제외하던 것. 1980. 1. 1.(대통령령 제9702호)부터 제1호 문언이 제외하므로 규칙으로 제외하고, 그 전은 `oldDecreeDoc` 판단으로 받는다(2026-12-25 독립 검토에서 1989년으로 잡은 것을 고침).
- 건설자금이자를 이름만으로 포함하던 것. 차입금이 그 취득에 충당되었다는 판단(`loanForAcq`)을 요구한다([법리] 85누430, 86누811, 2014두46935).

## 4. 조문으로 확인하지 못한 점

- legalize-kr 저장소의 이력이 얕아(커밋 1개) 옛 조문 원문을 볼 수 없었다. 현행 제10조~제10조의6, 시행령 제14조의2·제18조·제2조만 원문으로 확인했다.
  옛 버전의 경계(공포번호·시행일·내용)는 `docs/acq10/versions.md`와 `scripts/acq10/law_dates.tsv`를 그대로 썼고,
  판결문이 인용한 조문(구 제111조 제2항·제5항 제3호·제5호, 구 시행령 제82조의3 제1항의 1993년 전·2010년 전 문언, 제82조의2 제1항 제1호, 제80조의2 제1항,
  2018년 전 제18조 제1항 제5호·제7호)과 맞는 것만 대조했다.
- 대조하지 못한 것: 1964~1988년 제5항 각 판의 문언(국가 등·은행·정부관리기업체, "법인의 취득", 증서의 범위), 1979~1988년 구 시행령 제82조의2의 "판결문 등" 정의,
  1989~1995년 제6항과 그 증서의 범위, 제5항 괄호의 교환(1973~1991), 1985년 할인액, 1994년·1995년 법인 아닌 자 제외, 2011. 5. 30. 채권 매각차손, 2019년 중개보수, 2020년 붙박이·정원.
- 설계비·소개수수료가 2010. 1. 1.(대통령령 제21975호)에 이름에서 빠졌다고 본 것은 `versions.md`와 판결문 인용(2009두12150, 2009두22034)에 따른 것이다.
  2013두5517은 같은 판을 인용하면서 설계비를 적지 않았다. 2010~2018년의 소개수수료는 이름 규칙이 없다(용역비·수수료 + `serviceNeeded`로만 들어간다).
- 지목변경의 과세표준(구 제111조 제3항)은 원문을 보지 못했다. `forChange` 판단으로만 받는다.
- 법률 제18655호의 제10조 관련 시행일(2023. 1. 1.)과 대통령령 제32293호 제18조의 시행일은 `versions.md` §5(부칙)를 따랐다. `law_dates.tsv`의 기본 시행일(2022. 1. 1.)과 다르다.
- 옮기지 않은 조문: 제10조의5(차량·기계장비, 합병·대물변제·교환 특례), 부담부증여의 채무액 분리(제10조의2 제6항), 2010~2022년 제6항(건축·대수선 90% 특례),
  2020년 제10조 제7항(통보·조사 확인 금액. `OffReport`를 2020년 전으로 막는 데만 썼다), 2014년 법인장부의 객관적 증거서류 요건, 시가인정액 산정, 연부금액의 뜻(77누172),
  과점주주 지분 계산, 건설자금이자 금액 산정(2013두5517).
- [법리]로 둔 간접비용 기준(95누4155의 "실제로 물건 자체의 가격으로 지급된 것·그에 준하는 취득절차비용", 필요불가결한 준비행위)은 2010년 시행령이
  간접비용을 열거식으로 바꾼 뒤에도 그대로 쓰이는지 날짜로 가르지 않았다(2016두61907, 2025두34052가 같은 표현을 쓴다는 옛 요약만 보았다).

## 5. 시범 3건

| 사건 | 결과 | 전제 |
|---|---|---|
| 2008두17783 | 증명(약한 목표 `ActualBarredOn w .report`) | 인정사실 4, 판단 전제 0. [법리] 2008두17783(이 판결 자신) |
| 2009두12150 | 증명(`CostUnlawful w`) | 인정사실 3, 판단 전제 2(증명에는 `forSale` 하나만 씀). [법리] for_sale(이 판결 자신) |
| 2001두5521 | 미증명(no_facts) + 부분 증명 `¬ GroundMet w .judgment` | 처분이 삼은 가액의 종류를 말하는 문장이 없다 |

## 6. 검토자가 고친 것

- `ActualBarredOn`, `DefaultKeptOn`에 `OldRegime w`를 더했다. 제5항 사유는 2022. 12. 31.까지의 체계에만 있으므로, 그 조건이 없으면
  2023년 이후 취득에서도 "사유 불충족 → 위법/적법"이 증명되었다. `actualBarredOn_report`는 `OffReport`(2020. 1. 1. 전)에서 `OldRegime`을 끌어낸다
  (`oldRegime_of_lawOff_16855`).
- `GroundMet w .deed`의 1989~1995년(제6항) 가지: 공정증서·검인계약서만 받던 것을, 그 밖의 계약서는 `oldDecreeDoc` 판단이 있으면 받도록 했다.
  95누1491이 검인계약서가 아닌 매매계약서를 "제6항 소정의 기타 증서"로 보았는데, 앞의 규칙으로는 그 경우 `¬ GroundMet w .deed`가 증명되었다.
- `NewBase`: 연부금액(`.installment`)을 `False`로 두어 2023년 이후 연부취득의 연부금액 과세가 `NewBaseBarred`로 증명되던 것을
  제10조 단서대로 고쳤다. 제10조의3 제2항 괄호(부당행위계산 + 시가인정액 산정 곤란 → 시가표준액)를 더했다(괄호가 들어온 개정 시점은 확인하지 못함).
- `NewBaseBarred`에 `NewCovered`(옮긴 조문이 정하는 취득 원인)를 요구했다. 앞의 규칙으로는 합병·교환·현물출자처럼 옮기지 않은 특례(제10조의5 제3항,
  시행령 제18조의4)가 정하는 취득도 "조문이 정한 가액이 아니다"로 증명되었다.
- `NamedOut`의 광고선전비: 시행령 문언은 "판매를 위한 광고선전비"이므로 이름만으로 빼지 않고 `forSale`을 요구한다.
- 목표에서 `CostBarredOn w .asPrice`, `.procedure`, `.attached`, `.prep`을 뺐다. 판단 전제 하나(`¬ w.paidAsPrice` 등)를 그대로 되풀이해 닫히는 목표다.
  `.direct`(비용 이름 + 판단), `.named`(시행령 버전 계산), `.equivalent`, `.change`는 남겼다.
- [법리] for_sale(2010년 전에도 분양에 관한 비용은 제외)은 지우지 않았다. 일반 법리 문장은 없지만 2009두22034(대리사무보수·신탁보수)와
  2009두12150(주택분양보증수수료)이 그렇게 본 원심 판단을 수긍했고, 2009두22034는 대법원 스스로 "단순히 분양과 관련된 것"과 필요불가결한 준비행위를 갈랐다.
  출처 순서와 설명을 그에 맞게 고쳤다. 사람 검토에서 다시 볼 곳이다.
- 그대로 둔 한계: 제10조의2 제2항 제2호(1억원 이하, 납세자가 정하는 가액)는 납세자의 선택을 가르지 않는다. `NewBase w .actual`은 연부취득 여부를 가르지 않는다.
  `DefaultBaseBarred`는 신고가액 = 사실상의 취득가격인 경우를 가르지 않는다. 제6항 증서(1989~1995)만으로는 `DefaultBaseBarred`가 서지 않는다(증서 가액과 시가표준액을 견줄 필드가 없다. 2026-12-25). 1964~1976년 제5항의 공공단체·정부관리기업체·은행 사유는 `Ground`에 없다.
- 시범 2009두12150의 f3 구절을 "누락된 것으로 보고 … 처분을 한 사실"(과세관청의 평가가 섞임)에서 "피고가 이를 이 사건 건축물의 취득가격에 산입하여 한 이 사건 처분"으로 바꿨다.
