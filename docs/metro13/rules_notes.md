# metro13 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/LocalTax/Metro/Rules.lean`, 어휘·목표: `docs/metro13/rules.json`.
시범 판결: 2012두13511, 2007두26629, 2003두7620(쟁점 2개), 2001두10974. 사람 검토 전이다.

## 1. 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력(`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `date`(없으면 선고일) | `regDate`, `acqDate`, `eventDate`. 버전은 `lawBefore`·`decreeBefore`·`decreeAsOf` 표기와 납세의무 성립일(`taxDate`)로 고른다. 선고일은 쓰지 않는다 | 원자 사실 + 규칙(`On`, `Off`, `LawOn`, `LawOff`) |
| `tax`, `trigger` | `tax`, `basis`(처분의 근거 조항), `eventKind`(설립·주식 인수·지점 설치·전입) | 원자 사실 |
| `inMetro` | `propPlace`·`eventPlace`·`fromPlace`(서울/서울 밖 과밀억제권역/부산/대구/그 밖)에서 `InMetro`, `PropOk`, `RouteOk`, `DeemedSeoulEntry`로 끌어낸다 | 원자 사실 규칙 |
| `recognized`(설립·설치·전입이 요건대로 있었다) | `TriggerMet`. 설립은 소재지, 인수는 `DormantOn`과 `dormantGround`, 지점은 `branchRegistered`(원자)와 `branchSubstance`·`regExcused`(평가), 전입은 경로(`RouteOk`, 1985~1995년 서울→부산·대구는 `seoulExitEntry` 평가)와 `moved`(원자) 또는 `deFactoMove`(평가) | 규칙 + 평가 4개 |
| `dormant` | `eventKind = .takeover`, `dormantGround`(시행령 각 호), `DormantOn`/`DormantOff`(법률 제9924호, 2010. 1. 1.) | 원자 사실 규칙 |
| `within5y` | `Within5y`, `Over5y`, `BeforeEvent`(`eventDate`와 `acqDate`의 산술), `AfterEvent`(1977. 9. 19.까지, `eventDate`와 `regDate`). 판결문에 날짜가 없고 "5년 이내"라고만 하면 이 규칙 술어를 판단 전제로 받는다 | 원자 사실 규칙 |
| `related` | 버전별 범위 요건으로 갈랐다: `ownUse`(1985. 8. 25.까지, 직접 업무·사업 사용), `related`(1984/1985~2010 '일체의 부동산등기'에 관한 판례 법리), `officeUse`(2009. 5. 21.~ 설립 등 이전 취득). 본점 신·증축 사건의 `related`는 `hqOfficeUse`, 공장은 `factoryNew` | 평가적 원시 술어 |
| `excludedIndustry` | `exemptIndustry` | 평가(업종 목록이 거의 매년 바뀌어 목록을 옮기지 않았다) |
| `directUse` | `directUse` | 평가 |
| `justifiable` | `justCause`. 기한 경과는 `NotUsedInTime`(`unusedUntil`, `housing`, 등기·취득일. 주택건설 3년은 1994. 1. 1.~)로 계산하고 `Recaptured`로 묶었다 | 평가 + 원자 사실 규칙 |
| `merger` | `MergerExcluded` = 버전(2002. 1. 1.~) ∧ `BothOld`(합병일·두 법인 설립일의 산술) ∧ `fromMerger`(평가) | 규칙 + 평가 |
| (없음) | `creditPurpose`(채권 보전·행사 목적, 2001. 1. 1.~), `continuedExisting`(89누466), `inComplex`(산업단지) | 평가 2개, 원자 1개 |

결론 술어: `Heavy w`(본문 요건: 근거별로 `CorpHeavy = TriggerMet ∧ PropOk ∧ Scope`, `HeadOfficeHeavy`, `FactoryHeavy`),
`¬ Heavy w`, `Excepted w`(단서·제외. 본문과 따로 둔다). 법원이 요건 하나만 판단한 쟁점은 `weak_goals`
(`TriggerMet w`, `Scope w`, `TriggerMet w ∧ Scope w`, `Recaptured w`, `ExemptUse w`)로 증명한다.

평가적 원시 술어(15개): `ownUse`, `officeUse`, `related`, `branchSubstance`, `regExcused`, `continuedExisting`, `deFactoMove`, `seoulExitEntry`,
`exemptIndustry`, `directUse`, `justCause`, `creditPurpose`, `fromMerger`, `hqOfficeUse`, `factoryNew`.

## 2. 가져오지 않은 옛 보정

- `given`/`givenNot`: 판결문이 적지 않은 요건(`none`)을 "다툼 없음"으로 보아 참으로 채우던 기본값. 새 구조에서는 문장이 없으면 전제가 없다.
- `calibrated`의 `related ∧ within5y`를 모든 시기에 똑같이 요구하던 것. 관계 요건은 판결문이 그 법리를 말한 버전에만 두었다
  (설립 등 이후분: 2003두7620, 구 시행령 제102조 제2항 1985. 8. 26.~2010 / 이전분: 2005두6546·2005두4205, 1984. 4. 6.~2009. 5. 20.).
  제13조 제2항 체계(2011~)의 이후분에는 두지 않았다(2012두13511: 5년 이내 취득 요건만 갖추면 용도 불문).
- `literal`의 `related ∨ within5y`(둘 중 하나면 범위 충족).
- `merger = true`이면 시기·상대 법인을 묻지 않고 중과하지 않던 것(`merger_not_heavy`). 합병 제외는 2002. 1. 1. 이후 기존법인끼리의 합병만 옮겼다.
  1978년(81누189), 2000~2001년(2003두7293) 합병 사건은 이 규칙으로 끌어낼 수 없다.
- 제외 업종에서 `directUse`를 기본 참, `justifiable`을 기본 거짓으로 두던 것.
- 날짜가 없으면 선고일로 버전을 고르던 것.
- `trigger = .headOfficeBuild`이면 `related` 하나로 결론을 정하던 것(이제 세목·시행일·권역·신축 여부를 따로 본다).

## 3. 조문으로 확인하지 못한 점

- legalize-kr 이력이 얕아(커밋 1개) 옛 조문 글자를 직접 보지 못했다. 버전 경계(공포번호·시행일)는 `versions.md`와 `data/statutes/…/index.tsv`,
  문언은 판결문이 인용한 조문 문장과 현행 조문(제13조, 시행령 제25~27조)으로 확인했다. law.go.kr 대조는 하지 못했다.
- 1977~1986년 구 제138조의 "대도시"를 정한 조문(`versions.md` §8-1). `InMetro`는 서울 항상, 서울 밖 수도권 1979. 1. 1.~, 부산·대구 ~1995. 8. 20.로 두었다.
- 과밀억제권역에 드는 시·군(수도권정비계획법 시행령 별표)은 저장소에 없다. 판결문이 "대도시 내인 ○○시"라고 적은 경우에만 `capital`로 옮긴다.
  산업단지·유치지역·공업지역 제외 가운데 산업단지만 `inComplex`로 두었다.
- 구 시행규칙 제55조의2(지점의 정의)의 신설일. 사업자등록 요건은 대통령령 제11399호(1984. 4. 6.) 이후에만 요구하도록 두었다(근거는 버전표의 "내무부령 사무소·사업장"뿐).
- 서울에서 부산·대구로의 본점 전입 제외(1985. 8. 26.~1995. 8. 20., 1991년부터 "서울 설립 후 2년 경과 법인") 조문. 그 기간 그 경로는 평가 술어 `seoulExitEntry`가 있어야만 `RouteOk`가 나오고, 없다고 해서 `¬ RouteOk`가 나오지도 않는다.
- 84누238·85누1의 "당해 대도시" 법리는 제138조 제1항 제2호(법인등기)에 관한 판시다. 제3호 부동산등기에는 2001두10974가 같은 제4항을 적용했다.
- 설립 등 이전 취득분은 설치 때 납세의무가 성립한다는 판시(91누10619)에 따라, `BeforeScope`의 버전은 등기일과 설립·설치·전입일 가운데 늦은 날로 고른다(`OnB`, `OffB`). 제13조 체계에는 버전 갈림이 없어 적용하지 않았다.
- 5년 창: `YYYYMMDD + 50000`으로 계산한다(초일 산입 여부, 2월 29일은 따지지 않는다). 창의 끝점은 취득일(`acqDate`)이다. 판결문에 취득일이 없고 등기일만 있으면
  날짜로 끌어내지 않는다(판결문이 "5년 이내에 취득"이라고 했으면 `Within5y`를 판단 전제로 받는다). 1977~1981년 문언의 끝점은 모호하다(`versions.md` §8-3).
- 1977. 9. 20.~1981. 12. 31. 이후분과 1982. 1. 1.~1984. 4. 5. 이전분은 문언에 용도 요건이 없는데 84누3·80누98·82누42의 법리로 `ownUse`를 요구했다.
- 2003두7620의 관계 법리가 제13조 제2항 체계에도 미치는지는 판결문으로 확인하지 못했다(2에 적은 대로 2011년 이후에는 두지 않았다).
- 채권 보전·행사 목적 제외가 설립 등 이후분에도 미친다는 것은 2008두15091의 조문 읽기와 현행 "이하 이 조에서 같다"에 따랐다(`versions.md` §8-5는 모호하다고 적었다).
- 1992~1994년 본점 중과의 권역(이전촉진권역·제한정비권역)은 `Place`로 가르지 못해 서울·수도권으로 근사했다.

## 4. 옮기지 않은 것(해당 쟁점은 `rule_gap` 또는 `vocab_gap`)

- 제138조 제1항 제1호·제2호(법인등기·증자등기) 중과, 세율(5배·3배·표준세율 산식), 가산세, 신뢰보호.
- 제외 업종의 개별 목록, 겸영·겸용 부분 안분, 2년 이상 미사용 매각·겸용 추징, 임대 불가피 업종 간주, 사원주거용 부동산.
- 기존법인과 5년 미경과 법인의 합병(자산비율), 적격분할, 신탁재산, 휴면법인 인수의 지분 비율·과점주주 시점.
- 공장의 범위(부령), 승계취득·업종변경, 유치지역·공업지역. `FactoryHeavy`는 소재지와 평가 술어 `factoryNew`뿐이다.
- 한 부동산이 본점과 지점에 함께 관계될 때의 부분 중과(2003두7620)는 쟁점을 둘로 나누어 적는다. 면적·지분 안분은 옮기지 않았다.

## 5. 검토에서 고친 것 (규칙 검토자)

- `acqPoint`(취득일이 없으면 등기일로 5년 창을 재던 것)를 지웠다. 2003두7620은 "등기 때 납세의무가 성립하고 세율은 그때 법령에 따른다"고 했을 뿐
  5년 창을 등기일로 잰다고 하지 않았다. 조문은 "5년 이내에 취득하는"이다. `AfterEvent`(1977. 9. 19.까지 "그 이후의 부동산등기")만 등기일로 잰다.
  `whole_text_fields`에서 `acqDate`를 뺐다.
- `BranchOk`: 구 시행규칙 제55조의2는 비과세·과세면제대상 사업장을 포함하고(96누10539가 예외로 판시), 현행 시행규칙 제6조는 "등록대상 사업장"이다.
  `branchRegistered = some false`만으로 지점이 아니라고 끌어내지 못하게 평가 술어 `regExcused`를 두었다.
- `RouteOk`: 옮겨 오기 전의 곳이 그때 대도시가 아니었으면 전입으로 본다(1979. 1. 1. 전 서울 밖 수도권→서울). 서울→부산·대구(1985. 8. 26.~1995. 8. 20.)는
  본점 전입만, 1991년부터는 2년 경과 법인만 빠지므로 `¬ RouteOk`가 나오지 않게 `seoulExitEntry`를 두었다.
- `Excepted`의 산업단지: 본점·주사무소 사업용 부동산(제13조 제1항 전단, 구 제112조 제3항)의 과밀억제권역에는 산업단지 제외가 없다.
  `ComplexExcluded`로 떼어 `basis ≠ .headOffice`와 1987. 1. 1.(대통령령 제12028호) 이후로 한정했다.
- `NotUsedInTime`: 주택건설사업 3년 기한은 1994. 1. 1.(대통령령 제14041호) 이후와 제13조 체계에만 둔다. `deadlineYears`는 지웠다.
- `BeforeScope`의 버전 선택에 91누10619를 반영했다(`OnB`, `OffB`).
- 목표 `¬ ExemptUse w`를 뺐다. 판단 전제 `¬ w.directUse`(또는 `¬ w.exemptIndustry`) 하나를 그대로 되풀이해 닫히기 때문이다.
  그런 쟁점은 `Heavy w`를 증명하거나, 안 되면 미증명으로 두고 `partial`에 적는다.
- `dormantGround`, `unusedUntil`, `newBuild`의 주석을 고쳐 결론 문장("휴면법인에 해당", "직접 사용하지 않았다")에서 값을 옮기지 않게 했다.
- 시범 판결: 2012두13511의 증명과 2003두7620의 모델을 `acqDate` 기준으로 고쳤다. 2003두7620의 `basis` 출처를 참조조문(m1)에서 판단 문장(s9)으로 바꿨다.

검토하고 그대로 둔 것: `Place.capital`은 법원이 "대도시 내인 ○○시"라고 적은 것을 옮기는 값이다(별표 열거로 정해지는 분류이고 평가가 아니다).
`Heavy`는 본문 요건만 말하고 산업단지·채권 보전 목적·제외 업종 같은 소극 요건은 `Excepted`에 따로 둔다(없다는 문장이 판결문에 없기 때문).
`ExemptUse w` 목표는 평가 술어 둘(`exemptIndustry`, `directUse`)의 논리곱이라 규칙이 더하는 것이 없다. 조문 구조(업종 ∧ 직접 사용)가 그렇다.
