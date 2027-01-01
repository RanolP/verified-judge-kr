# pit104 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/PIT/Rate/Rules.lean`, 선언: `docs/pit104/rules.json`. 사람 검토 전이다.

## 결론 술어

- `Applies w`: 처분이 적용한 세율 구분(`w.applied`)의 본문 요건 충족 → 법원 결론 `lawful`.
- `¬ Applies w`(본문 요건 불충족), `Excepted w`(단서·예외 해당) → `unlawful`.
- 단서·예외가 없다는 것은 전제할 수 없어 `Applies`에 넣지 않았다. 그래서 `Applies w`와 `Excepted w`가 함께 참일 수 있고,
  `Applies w`는 "예외를 빼고 본 요건 충족"만 뜻한다.

## 옛 Bool 입력이 바뀐 곳

| 옛 입력(`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `applied`, `appliedHold`, `threshold` | `applied : Applied`(`.shortTerm 구간`, `.multiHouse n`) | 원자 사실(처분 내용) |
| `date`, `acqDate`, `predAcqDate`, `succession` | `transferDate`, `acqDate`, `decedentAcq`, `donorAcq` → `holdStart`, `HeldUnder`, `BandMet` | 원자 사실 + 규칙 |
| `holdClass`(법원이 인정한 구간) | 없음. 날짜가 없으면 증명하지 않는다 | 삭제 |
| `registered` | `reg : Reg`(본인 명의 / 수탁자 명의 / 없음) → `Registered` | 원자 사실 + [법리] 85누310 등 |
| `regFeasible` | `buyer`, `pricePaid`, `earlyRegClause`(사실) + `regFeasibleSpecial`(평가) → `RegImpossible` | 사실 + 평가 + [법리] 2013두10519, 2011두7557 |
| `exclusion` | `excludedBy : Exclusion → Prop` + `ExclusionInForce`(호별 시행 기간) | 평가 + 규칙 |
| `unavoidable` | `noEvasionPurpose`, `harshToBlame` | 평가 둘([법리] 94누8020) |
| `useMet` | `landUse`, `absenteeThroughout`(사실) → `FarmAbsentee`; 그 밖은 `itemPeriod` | 사실 + 평가 |
| `excuse`, `excuseDecedent` | `useRestricted`, `otherExcuse`, `periodShort` → `NonBizExcepted` | 평가 셋 |
| `otherPartNonBiz` | 없음(아래 "옮기지 않은 것") | 삭제 |
| `houses`, `spouseHouses`, `marriageDate` | 같은 이름의 사실 + `spouseAtMarriage`(혼인 당시 배우자 주택 수), `presaleContracts`, `acquiredAfterMarriage` → `units`, `MultiHouse`, `MarriageDeduct`, `MarriageTransient` | 원자 사실 + 규칙 |
| `generalHouses`, `transferredSpecial` | `excludedCount : Nat → Prop`(제외 주택이 k개라는 판단), `transferredExcluded` | 평가 |
| `tempReplacement` | `replacementTransient` | 평가([법리] 2010두27806) |
| `regulatedArea` | `inRegulatedArea : Option Bool` | 원자 사실 |
| `sme` | `sme : Prop` | 평가 |
| `major` | `majorShareholder : Prop`(시행령이 정한 대주주인지는 판단) | 평가 |
| `asset` | `asset : Asset`(양도자가 내놓은 자산) → `Covered`, `ForeignShare` | 원자 사실 + 규칙 |
| `appliedRate`, `housing` | `housing`만 남김. 세율 수치 대조는 결론에 넣지 않음 | — |

평가적 원시 술어(14개, 모두 `Prop` 필드): `excludedBy`, `noEvasionPurpose`, `harshToBlame`, `regFeasibleSpecial`, `itemPeriod`,
`useRestricted`, `otherExcuse`, `periodShort`, `transferredExcluded`, `marriageTransient`, `replacementTransient`, `sme`,
`excludedCount`, `majorShareholder`.

## 가져오지 않은 옛 보정·기본값

- "적혀 있지 않으면 다툼 없는 것으로 본다"는 기본값 전부(`since`·`within`의 `none => true`, `coveredAsset`의 `none`,
  `registered.getD false`, `houses`가 없으면 충족, `regulatedArea.getD true`, `sme.getD false` 등).
  새 규칙은 사실이 없으면 성립하지 않는다.
- 양도일이 없을 때 "구 법 표기의 마지막 적용일"을 양도일로 넣던 것. "제n호로 개정되기 전의 것" 표기는 상한만 알려 주므로
  `Before`(2016년 주식 개정 전인지)에서만 쓴다. 시행 시기의 하한(`Since`)은 양도일이 있어야 한다.
- 혼인 뒤 1년 이내는 차감, 1~5년은 유보라는 구간(판결이 정하지 않은 모형 선택). `marriageTransient` 판단 전제로 둔다.
- 부동산을 취득할 수 있는 권리면 `regFeasible` 기본값을 거꾸로 두던 것. 판결이 말한 요건(지위 양도·탈퇴, 대금 미청산,
  특약 등 특별한 사정)으로만 옮겼다.
- `rateOk`(처분 세율과 조문 세율의 대조), `toVerdict`의 판단 유보 계산.
- 2006년 양도분을 비사업용 토지 "구분"으로 본 것은 조문 근거(제104조의3 2006. 1. 1. 시행)가 있어 `Since w 20060101`로 남겼다.

## 옮기지 않은 것

- 한 필지의 사업용·비사업용 부분을 별개 자산으로 본다는 법리(2012두15371): 자산 단위를 나누는 어휘가 없다.
- 비사업용 토지 증명책임(2010두8423), 수용도 "양도"라는 법리와 "법률의 규정에 의한 등기 불능"의 뜻(94누8020),
  승계조합원의 신축주택 취득일(2010두12033, `acqDate`를 그 자산의 취득일로 적는 것으로만 반영), 명의신탁 지분의 소유 귀속(2011두5056).
- 비사업용 토지의 임야·목장용지·그 밖의 토지 각 호, 기간 기준 일수 계산, 시행령 제168조의14 제2항·제3항 각 호,
  시행규칙 제83조의5 각 호: `itemPeriod`·`otherExcuse`·`periodShort` 판단 전제로만 받는다.
- 중소기업기본법의 업종별 기준(상시 근로자 수 등)과 판정 기준일: `sme` 판단 전제. 대주주 요건(시행령 제167조의8): `majorShareholder` 판단 전제.
- 조합원입주권을 주택 수에 넣는 규정, 2주택 중과의 시행령 제167조의10 제외 주택, 07006 부칙 제16조 경과조치,
  09270 부칙 제14조, 조정대상지역 한시 배제, 탄력세율, 누진세율 세액.

## 조문으로 확인하지 못한 점

- 이 작업에서는 git을 쓰지 못해 legalize-kr의 과거 판을 열지 못했다. 개정 연혁(세율, 구간, 시행일)은
  `docs/pit104/versions.md`의 표와 판결문이 인용한 구법 문언, 현행 `kr/소득세법/*.md`만 대조했다.
- 시행령 제168조 제1항 각 호의 시행령 부칙 적용례(시행일을 양도일 경계로 둠), 1980. 12. 13.~12. 31. 양도분 세율.
- 시행령 제168조의6의 기간 기준은 현행(100분의 40)만 읽었다. `FarmAbsentee`는 내내 재촌·자경하지 않은 경우만 다뤄
  기준 수치와 무관하지만, 2년 미만 보유 등 세부 판은 확인하지 못했다.
- 시행규칙 제83조의5 제1항 제9호의 기간은 판결(2010두21020)이 2년, 현행이 5년이다. 개정 시점은 확인하지 못해 규칙에 넣지 않았다.
- 국외자산 세율(제118조의5), 제104조의3, 시행령 제167조의3·제167조의8·제168조의6·제168조의14는 `data/statutes`에 없어 sha256이 없다.

## 날짜 계산

- 보유기간은 취득일을 넣어 센다([법리] 91누8548). 다음 날은 달력 함수 `nextDay`(월별 날수·윤년)로 센다.
  `HeldUnder n a t`는 `nextDay t < a + n*10000`, `HeldAtLeast`는 정확히 그 반대다.
  증명에서는 `simp [BandMet, HeldUnder, HeldAtLeast, nextDay, daysIn]`로 푼다.
  2월 29일 취득이면 `a + n*10000`이 달력에 없는 날일 수 있고, 그때는 2월 28일까지 보유해야 `n`년 이상으로 센다.
- `decedentAcq`, `donorAcq`는 판결문 전체에 상속·이월과세 취득이라는 말이 없으면 `= none`으로 둘 수 있게
  `whole_text_fields`에 넣었다. 닫힌 세계 가정이므로 검토자가 볼 곳이다.

## 시범 3건

| 사건 | 구분 | 결론 | 증명 |
|---|---|---|---|
| 91누8548 | 단기보유(2년 미만) | 위법 | `¬ Applies w`. 사실 5개(둘은 전체 무언급), 판단 전제 없음 |
| 2011두7557 | 미등기 | 적법 | `Applies w`. 사실 5개, 판단 전제 1개 사용(`regFeasibleSpecial`), 나머지 2개는 예외 부정 기록 |
| 2009두10840 | 3주택 중과 | 위법 | `Excepted w`. 사실 5개, 판단 전제 1개(`marriageTransient`), 이 판결이 세운 법리 |

2011두7557의 `w.reg = .absent`는 사실 문장 s12의 경위(원고가 잔금을 연체한 채 권리를 넘겼고 소외 2가 잔금을 내고 등기를 마침)에서 옮겼다. 원고 명의 등기가 없다는 직접 구절은 없다.

## 검토에서 고친 것 (규칙 검토자, 2026-12-23)

규칙
- `HeldUnder`: 옛 정의는 월말 보정 때문에 28일 이후 양도에서 실제로는 기간 미만인데도 성립하지 않았고, 그 부정으로
  `¬ Applies w`(위법)가 잘못 증명될 수 있었다(예: 취득 2005. 6. 15., 양도 2006. 4. 30., 1년 미만). `nextDay`로 정확히 세게 고쳤다.
- `BandMet .under1y`: 1979년부터로 되어 있던 것을 2002. 1. 1.부터로 고쳤다. 2001년까지는 조문에 "2년 미만" 한 구간뿐이라
  처분이 1년 미만을 전제했더라도 `.under2y`로 적는다(옛 정의로는 1년 6개월 보유가 위법으로 증명될 수 있었다).
- `units`: 2021. 1. 1. 이후 취득한 분양권만 센다(법률 제17477호 부칙 제4조 확인).
- `MarriageDeduct`: 시행령 제23588호 부칙 제2조 제2항("양도소득에 관한 개정규정은 시행 후 최초로 양도하는 분부터")을 확인했다.
  2012. 2. 2. 경계는 좁힌 것이 아니라 부칙 그대로다. 제9항은 3주택 규정이므로 `n = 3`으로 좁혔고, 혼인 뒤의 양도(`m ≤ t`)를 넣었다.
  빼는 수는 조문대로 양도일 현재 배우자 보유 주택 수(`spouseHouses`)다.
- `MarriageTransient`([법리] 2009두10840): 판결은 3주택 중과만 말하므로 `n = 3`으로 좁혔다. 혼인 뒤의 양도이고
  혼인 당시 배우자 주택(`spouseAtMarriage`, 새 사실 필드)을 빼면 3주택에 못 미친다는 것은 사실로, "일시적"만 판단 전제로 받는다.
- `MultiHouse`: 중과 대상은 주택이므로 `asset = .realEstate`를 넣었다(`housing`은 조합원입주권도 참이다).
- `excludedHouses : Nat`(평가 값) → `excludedCount : Nat → Prop`, `majorShareholder : Option Bool` → `Prop`.
  대주주 해당 여부는 시행령 기준(지분율·시가총액)에 따른 법적 판단이다.
- `unregisteredRate` 삭제: 결론에 쓰이지 않고 1980. 12. 13.~12. 31. 경계를 확인하지 못한 수치였다.
- `nominee_registration`의 출처에서 85누163을 뺐다. 그 판결은 명의신탁 등기 법리가 아니라 원고들이 토지를 매수해 양도한
  사실 자체가 없다(동업 지분 분배)는 이유로 처분을 취소했다. 이 규칙으로는 증명되지 않을 것이다(`rule_gap`/`vocab_gap` 예상).
- `[법리]` 표시 규칙의 출처 판결문을 대조했다: 85누310·86누232·86누914·89누8057(명의신탁 등기), 94누8020·2004두9494·2011두7557(부득이한 사정,
  두 요건의 논리곱), 2013두10519·2011두7557(매수인 지위), 91누8548, 2010두18543·2011두14425·2014두7886·2023두34637, 2010두21020, 2009두10840,
  2010두27806, 2024두54560, 2011두18557. 모두 판결문에 있다.

시범 판결
- 91누8548: 증명 전술만 새 `HeldUnder`에 맞췄다.
- 2011두7557: f4(`reg = .absent`)의 출처를 판단 문장 s13에서 사실 문장 s12(소외 2가 잔금을 내고 등기를 마친 사실)로 바꿨다.
  f5의 구절도 양도 당시 잔금 미납을 직접 말하는 구절로 바꿨다.
- 2009두10840: f5를 `spouseAtMarriage = 1`로(구절은 혼인 당시의 주택 수다), f4·a1의 구절을 넓혀 양도 시점과 "10개월여"를 담았다.

남은 한계(사람이 볼 곳)
- `NonBusiness`의 농지 아닌 토지와 기간 계산이 필요한 농지는 `itemPeriod` 판단 전제 하나로 받는다. 이 경우 `Applies w`는
  시행일·자산 종류에 그 판단 하나를 더한 것이어서, 법원이 "비사업용 토지에 해당한다"고만 한 구절을 `itemPeriod`로 받으면 결론을 되풀이하는 셈이 된다.
  각 호 해당과 기간 기준을 말하는 구절이 있을 때만 받는 것이 맞다.
- `FarmAbsentee`는 제104조의3 제1항 제1호 가목 단서(농지법 등에 따라 소유할 수 있는 농지로서 시행령이 정한 경우)와 나목을 다루지 않는다.
- `houses`는 시행령 제167조의3 제1항 제1호(지방 저가주택) 등 수에 넣지 않는 주택을 가르지 않는다.
- `ForeignShare`에는 시행 기간이 없다. 제118조의5 제1항 제3호는 2017. 12. 19., 제118조의2 제3호는 2019. 12. 31. 삭제되었으나 신설 시점과 부칙을 확인하지 못했다.
- `decedentAcq`·`donorAcq`의 전체 무언급(`= none`)은 닫힌 세계 가정이다. `donorAcq`는 이월과세 대상이라는 판단을 품는다.
- `MarriageDeduct`의 "5년 이내"는 끝날을 넣지 않았다(`t < m + 50000`).

## 2026-12-25 독립 검토 뒤

판정 전체는 `docs/independent_review_gift45_pit98_nts55_inh13.md`.

- `asset`은 양도자가 내놓은 자산이다. 무엇을 내놓았는지가 다툼이면(2011두18557) 판단 전제로 받는다.

## 2027-01 규칙 추가

사람 검토 전이다. `Applies`·`Excepted`의 뜻은 바꾸지 않았다.

- `UrbanFarmNonBiz`(조문: 제104조의3 제1항 제1호 나목, 시행령 제168조의6 제3호·제168조의8 제4항~제6항, 2007. 10. 17. 판): 소유기간 3년 미만이고 편입 뒤 내내 도시지역 농지인 경우만.
  단서는 편입 전 소유기간이 1년에 못 미치면 들 수 없다는 경우만 말한다. 제168조의8 제3항의 상속·이농 농지는 다루지 않는다. 일수는 `dayNo`로 세며 원심의 751일·407일과 맞는다.
- `CompletionStart`·`ShortTermBuilt`: 시행령 제162조 제2항(미완성 목적물은 완성된 날)과 2010두12033의 법리. 제1심은 제162조 제1항 제4호를 들었으나 날짜는 같다.
- `GraceLowRate`: 유예기간 중의 흡수합병이 유예를 끊지 않는다는 것은 2012두17520의 해석이다. 구 중소기업기본법 시행령 제9조 제1호 문언("유예기간 중에 있는 기업과 중소기업이 합병하는 경우")만
  보면 달리 읽힐 수 있어 사람이 볼 곳이다. 예전의 판단 전제 `sme`를 뺐다. 사업연도는 역년으로 보았다.
  판결이 말한 대로 중소기업을 합병했거나 합병이 없는 경우만 말한다. 합병 상대가 중소기업이라는 점(다투지 않음)은 판단 전제로 받는다.
- 검토에서 내린 것: 2016두43091(명의신탁자가 계약당사자라는 판단은 상고이유 제1점의 다툼이라 전제로 받으면 순환이다). 명의신탁한 주택을 세는 규칙도 지웠다.
- `ForcedMoveTwoHouses`: 시행령 제167조의10 제1항 제3호의 일부 요건이라 부정에만 쓴다. 2026두30895의 양도일은 매매일과 등기일 사이로만 옮겼다.

## 2027-01 강도 점검

증명된 15건을 모두 다시 읽었다. 튼튼함 1(86누914-1), 약함 14, 내림 0. `Applies w`는 단서·예외를 말하지 않으므로 `weak_goals`에 넣었다. 사람 검토 전이다.

바꾼 규칙:

- `KeptPosition`(매수인의 지위 유지): 다시 맺은 매매계약과 자기 계약에 기한 잔금 지급에서 끌어낸다(2013두10519-1의 판단 전제를 뺐다).
- `RegFeasible`: `regFeasibleSpecial`을 사실 둘(대금을 거의 다 냄, 잔금만 내면 바로 넘겨받음)과 회피 의도(`evasiveUnpaid`)로 갈랐다.
- `UnregExcepted`를 `LegalBarExcepted`(상대적 불능은 빠진다)와 `UnavoidableExcepted`(전매이득 목적, 등기할 수 있었던 경우는 빠진다)로 나눴다. 94누8020-1과 2004두9494-1의 목표에 그 부정을 넣었다.
- 수용도 양도라는 법리(`expropriation_is_transfer`)를 드러냈다. 전에는 수용일을 양도일로 적으면서 말하지 않았다.
- `ForeignShare`는 `SoldUnderlyingShare`(예탁기관이 발행한 주식예탁증서의 원주를 내놓은 경우)를 뺀다. 2011두18557-1은 결론과 거의 같은 판단 전제를 쓰고 있었다.
- `SmeShare` = 판단 전제 `sme`, 온라인 소매 중개 법인의 규모 기준(`OnlineBrokerSme`), 유예기간(`GraceLowRate`). 2013두1812-1과 2012두17520-1이 `¬ Applies w`까지 간다.
- `FarmPeriodMet`(제168조의6 제1호의 일수 계산)·`RestrictedExcuse`(도시개발구역 지정은 경작의 제한이 아니다)로 2023두34637-1의 s45·s48을 증명한다.

사람이 볼 점:

- 2011두7557-1은 예외를 배척한 s18에 이유가 없어 목표가 결론보다 약하다.
- 2004두9494-1은 "원고들 명의로 등기할 수 있었다"는 다툰 판단을 전제로 받는다.
- 2023두34637-1의 날짜는 원고들이 증여받은 농지의 것이다. 망인 소유분은 취득이 더 일러서 기준을 마찬가지로 넘지만 따로 증명하지 않았다.
- 2013두1812-1은 자산총액 상한·독립성에 어긋나는 사정이 없다는 조건이 붙는다. 그런 사정은 판결에 주장도 판단도 없다.
- 2010두17281-1은 세율 요건만 말한다. 상고이유의 대부분인 위헌 주장과 부득이한 사유(법 제104조의3 제2항)는 다루지 않으므로 약한 목표로 두었다.
- 두 판결이 인용한 2010두23408은 말뭉치에 없어 근거로 쓰지 못했다.
