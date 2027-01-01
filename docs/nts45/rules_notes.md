# nts45 규칙 메모 (국세기본법 제45조의2 경정청구)

규칙: `VerifiedJudgeKr/NTS/Refund/Rules.lean`, 설정: `docs/nts45/rules.json`. 사람 검토 전이다.

## 결론 술어

- `Lawful w` = `OrdinaryOk w ∨ SubsequentOk w`.
- `OrdinaryOk w` = `Standing1 w ∧ SubjectCovered w ∧ OrdinaryTimely w` (제1항 본문).
- `SubsequentOk w` = `Standing2 w ∧ Ground w ∧ SubsequentTimely w` (제2항).
- `OriginalOpen w`: [법리] 증액경정처분일에 당초 신고분의 경정청구기간이 남아 있었다(2011두4855 등).
- 단서·예외도 결론 술어 안에 들어 있다(검토에서 고침. 따로 두면 단서·예외에 걸리는 청구가 적법으로 증명된다).
  `ProvisoApplies`(증가된 부분만 다투는 2008. 1. 1. 이후 청구)는 `OrdinaryTimely`에, `WhForeignBar`(비거주자·외국법인
  제외)는 `WhFiler`에, `GroundBarred`(법인세에서 해제의 특별한 사정)는 `Ground`의 해제 사유에 들어 있다.

`rules.json`의 `allowed` 목표에는 요건 전부(`Lawful`, `OrdinaryOk`, `SubsequentOk`) 말고도 요건 하나만 말하는
목표(`Ground w`, `OrdinaryTimely w`, `SubsequentTimely w`, `Standing1 w`, `Standing2 w`, `SubjectCovered w`)를 넣었다.
이 영역 판결은 대부분 한 요건만 판단하고(예: 사유 해당만 보고 파기환송) 나머지 요건의 사실(기한 내 신고 여부 등)을
적지 않기 때문이다. 요건 하나짜리 목표는 "적법하다" 전체보다 약한 명제이므로 집계할 때 구분해야 한다
(`rules.json`의 `goal_notes`). 이 목표를 허용할지는 검토자가 정할 일이다.
`denied` 쪽은 요건 하나가 빠지면 그 항의 청구 전체가 부적법하므로 `¬ OrdinaryOk w`, `¬ SubsequentOk w`를 목표로 하고
`not_subsequent_of_not_ground` 같은 보조 정리로 끌어낸다.

## 옛 Bool 입력이 바뀐 것

| 옛 입력 | 새 구조 |
|---|---|
| `standing : Bool` | 원자 사실 `claimant`(누가 청구했나), `filing`(기한 내 신고·기한후신고·무신고), `determined`(결정을 받음) → 규칙 `Filer1`, `Filer2` |
| `withholdingCovered : Option Bool` | 원자 사실 `claimant`, `whPaid`, `payStatementOnTime`, `taxYear` → 규칙 `WhFiler`. 대상 소득이 열거된 소득인지만 판단 전제 `whListed`로 남김 |
| `otherProcedure : Bool` | 원자 사실 `subject`(무엇을 구하나) → 규칙 `SubjectCovered`([법리] 2001두10721: 결손금 소급공제 환급은 대상 아님) |
| `timely : Option Bool` (날짜가 없을 때 법원 판단을 입력) | 없앰. 날짜(`due`, `addlDue`, `claimDate`, `eventDate`, `knownDate`)가 있으면 규칙 `OrdinaryTimely`, `SubsequentTimely`로 끌어내고, 없으면 법원의 판단 구절을 `Assessments`에 `¬ SubsequentTimely w` 같은 꼴로 받는다 |
| `claimDate`에 증액경정일을 넣던 것 | 별도 원자 사실 `increaseDate`와 규칙 `OriginalOpen` |
| `Claim.ordinary due amendedDue` | `due`, `addlDue` → 규칙 `BaseDue`([법리] 2009두20274, 2009두23587) |
| `Event.transactionJudgment` / `judgmentNotOnTransaction` (판결이 거래를 다른 것으로 확정했는지가 생성자에 들어 있었음) | 사실 `event = .ruling k`(판결·화해 등·사해행위취소·심사심판 결정) + 평가적 원시 술어 `aboutBasis`("그에 관한 소송"), `fixedOtherwise`("다른 것으로 확정"). 가액이 달라진 경우는 원자 사실 `basisAmount`, `ruledAmount`에서 `FixedOtherwise`를 끌어낸다 |
| `Event.relativeJudgment` | 사실 `event = .ruling .fraudRevocation` + 사실 `levy`. [법리]는 판결이 말한 범위(명의신탁 증여의제 증여세, 상속세)로만 넣음 |
| `Event.interpretationChange` | 생성자는 두되 `evaluative` 목록에 넣어 인정사실로는 못 쓰게 함(무엇이 "해석 변경"인지는 법원의 평가) |
| `Event.incomeUnrealized` | 사실로 쪼갬: `.forfeiture`(뇌물 등 몰수·추징 집행, [법리] 2014두5514), `.embezzlementRepaid`(횡령금 지급·환부, [법리] 2021두35346·2025두34152), `.debtorInsolvent`(채무자 도산) + 평가적 원시 술어 `unrealizable`([법리] 2013두18810) |
| `Event.rescission` | 사실 `.rescissionByRight`, `.rescissionLater` + 평가적 원시 술어 `unavoidable`(부득이한 사유). 법인세(`levy = .corporate`)에서는 `laterYearOffset`(특별한 사정)이 없어야 한다(`GroundBarred`) |
| `Event.prospectiveOnly`, `Event.other (qualifies : Option Bool)` | 없앰. 해당하는 호가 없으면 `.other` + 평가적 원시 술어 `similar`(시행령 제4호 "준하는 사유")로만 받을 수 있다 |

평가적 원시 술어: `aboutBasis`, `fixedOtherwise`, `unavoidable`, `unrealizable`, `similar`, `linkedExcess`,
`whListed`, `inNoticePeriod`, `whAgentUnable`, `laterYearOffset`. 그리고 생성자 `interpretationChange`.

제2항 제5호의 "법정신고기한이 지난 후에 발생"은 규칙 `AfterDue`(`due < eventDate`)로 따로 뒀다. 그래서 시행령 사유는
평가적 술어 하나만으로 증명되지 않는다(법정신고기한과 사유 발생일이 판결문에 있어야 한다).

## 가져오지 않은 옛 보정

- `timely := some true` 기본값("다툼이 없으면 기간 준수"): 조문에도 법리에도 근거가 없다. 날짜나 판단 구절이 없으면 미증명이다.
- `standing := true` 기본값: 같은 이유로 없앴다. "신고·납부하였다"만 있고 기한 내인지 없으면 `filing`을 옮기지 않는다.
- `Event.prospectiveOnly`(장래효 합의, 환매, 대손 확정 지연 등을 한 묶음으로 부정): 판결마다 이유가 달라 일반 법리가 아니다.
- `Event.other (some false)`("법원판단입력"): 결론을 그대로 입력하는 것이라 없앴다.
- `calibrated`의 `incomeUnrealized → some true` 일괄 처리: 횡령금 반환 사건(2021두35346, 2025두34152)과 어긋났던 부분.
  사실 종류별 법리로 나눴다.
- 옛 `ordinaryDeadline`의 제6303호 근사("2000. 12. 29.에 1년 기간이 남아 있으면 2년"): 부칙은 "시행일이 속하는
  과세기간분부터"라서 과세기간(`periodEnd` 또는 `taxYear ≥ 2001`)으로 가른다.
- 2012두8151을 "판결 확정일 = 안 날"로 근사하던 것: `SubsequentTimely`는 안 날이 없으면 사유 발생일 기준 기간 안인
  경우만 인정한다(안 날은 발생일보다 앞설 수 없다). 기간 도과는 발생일만으로 끌어내지 않는다.

## 조문으로 확인하지 못했거나 옮기지 않은 것

1. 제4항(현행 제5항)의 대상 소득 열거(소득세법 제73조 제1항, 제119조, 법인세법 제93조의 호, 제8139호·제9263호·
   제16097호·제16841호의 확대)를 버전별로 확인하지 못했다. `whListed`를 판단 전제로 둔 이유다.
   후단 괄호 단서(원천징수의무자 폐업 등 대통령령 사유)는 판단 전제 `whAgentUnable`로 받는다.
2. 법률 제4810호 부칙 제5조(1995. 1. 1. 이후 최초 개시 과세기간분부터)는 긍정 조건 `From1995`로 `OrdinaryOk`와
   `SubsequentOk`에 넣었다. 개시일이 있으면 개시일만 본다. 종료일만 있으면 1995. 12. 31. 이후이고 법인세이거나 귀속연도가
   1995 이상이어야 한다. 둘 다 없으면 귀속연도가 1995 이상이어야 한다. 상속세·증여세는 과세기간이 없고 적용 시점을 정하는
   부칙을 확인하지 못해 긍정 결론이 서지 않는다(`versions.md` 모호점 2). `OriginalOpen`에는 넣지 않았다.
3. 법률 제8830호~제10405호 전(2008. 1. 1.~2010. 12. 31.) 제1항 괄호("결정 또는 경정이 있는 경우에는 이의신청·
   심사청구 또는 심판청구 기간")는 [법리] 2012두12822에 따라 결정·경정으로 증가된 부분에만 걸리는 것으로 옮겼다
   (`ProvisoApplies`). 시행 시점 적용례가 없어 청구일 기준으로 가정했다.
4. 제1항 단서(증가된 부분은 안 날부터 90일, 제20611호부터 3개월)와 위 괄호의 일수 계산은 옮기지 못해 판단 전제
   `inNoticePeriod`로 받는다(`Date`가 `YYYYMMDD` 수라서 날수 계산을 할 수 없다). 증가된 부분만 다투는 청구인지는
   사실 `increaseDate`, `increasedOnly`로 가른다. 판결문 전체에 증액 결정·경정이 없으면 `w.increaseDate = none`
   (`src: "whole"`)과 `not_proviso_of_no_increase`로 `¬ ProvisoApplies w`를 얻는다.
5. 기간 계산: 초일불산입으로 같은 월·일의 n년·n개월 뒤를 말일로 삼았다. 말일이 공휴일일 때의 연장(제5조)은 없다.
6. 제6303호의 "안 날" 변경에는 적용례가 없다. 청구일이 2000. 12. 29. 이후면 안 날 기준으로 가정했다.
7. 제1항의 "수정신고한 국세" 추가(제7008호), 시행령 국외전출자 호(2018. 1. 1.~2019. 2. 11.)는 옮기지 않았다.
8. 제1항 각 호의 "초과할 때"·"미치지 못할 때"(세액의 당부)는 본안이라 규칙에 없다.
9. 사해행위취소 법리는 2012두8151(명의신탁 증여의제)·2014두46485(증여받은 재산을 상속재산으로 한 수증자 사망
   상속의 상속세, `Levy.inheritanceOfGift`)의 사안 범위로만 넣었다. 다른 세목의
   사해행위취소 판결은 일반 요건(`aboutBasis ∧ FixedOtherwise`)으로 남는다. 일반화해도 되는지는 검토가 필요하다.
10. 몰수·추징(`.forfeiture`)에는 `AfterDue`를 붙이지 않았다. 2014두5514가 근거 호를 특정하지 않았고("제45조의2 제2항 등"),
    2017두38812도 시점을 따지지 않고 사유 해당을 인정했다. 2014두5514의 "특별한 사정이 없는 한"은 옮기지 않았다.
11. `.rescissionByRight`(해제권 행사로 해제됨)는 사실로 뒀지만, 해제가 적법한지가 다투어진 사건(2016두59188,
    2026두30077)에서는 법원의 판단이다. 그런 사건에서 인정사실로 옮길 때 검토자가 봐야 한다.
12. `FixedOtherwise`의 가액 비교(`basisAmount ≠ ruledAmount`)는 제2항 제1호 "다른 것으로 확정"의 한 경우를 원자 사실로
    푼 것이다. 판결이 가액을 주문이 아니라 이유에서만 판단한 경우에도 쓰이는지는 검토가 필요하다.
13. 판결문 표기 "구 국세기본법(… 법률 제n호로 개정되기 전의 것)"은 버전 선택에 쓰지 않았다(cit52의 `lawBefore` 방식과
    다르다). 이 조문의 부칙은 모두 날짜·과세기간 기준이라 날짜에서 버전을 고른다. 2011두4855의 참조조문은 제7582호를
    "제7528호"로 적고 있다.
14. `From2000`은 판결문 연도가 2000이면 과세기간 종료일이 있어야 한다(2000 사업연도가 2000. 12. 29. 전에 끝날 수 있다).
    다만 `Past`는 2년 이상 체계의 말일보다 뒤면 어느 버전에서나 지난 것으로 보므로 그런 사건은 연도 없이도 증명된다.

## 규칙 밖 쟁점(미증명 `rule_gap`이 될 것으로 보이는 것)

심판대상 범위(2002두9261), 가산세 합산액을 이유로 한 거부(2006두13497), 청구 때 주장하지 않은 사유의 소송상 주장
(2010두13425), 거부의 처분성(2007두1781-1, 2007두21297), 관세법상 경정청구기간(2014두44830), 종부세 합산배제신고
(2017두73068), 통상 청구와 불복의 관계(2007두10792, 2021두39997), 기산점 법리(2017두38812-2) 등은 조문의 요건
구조에 대응하는 규칙이 없다.

## 시범 3건

| 사건 | 쟁점 | 결과 |
|---|---|---|
| 2011두4855 | 1 (2002 사업연도, denied) | `¬ OriginalOpen w` 증명. 인정사실 4개(법정신고기한, 증액경정일 등), 판단 전제 0 |
| 2011두4855 | 2 (2004 사업연도, allowed) | `OriginalOpen w` 증명. 인정사실 4개, 판단 전제 0 |
| 2017두41740 | 1 (allowed) | `Ground w` 증명. 인정사실 5개, 판단 전제 1(`aboutBasis`). 청구권자 사실이 없어 요건 전부는 못 함 |
| 2017두38812 | 1 (denied) | 미증명(`other`). 안 날의 날짜 구절이 없고 기간 도과 판단은 결론 자체라 받지 않는다. 부분 증명 없음(사유 해당은 "부적법" 결론의 일부가 아니다) |
| 2017두38812 | 2 (denied) | 미증명(`rule_gap`). 사유 해당과 발생일 기준 2개월 도과만 부분 증명 |

Lean 요령: `Date` 타입 변수에는 `omega`가 듣지 않는다. 구체적 수 비교는 `by decide`로 닫는다.

## 검토에서 고친 것 (규칙 검토자)

1. 제1항 단서와 제8830호 괄호: 설계안은 `ProvisoApplies`를 따로만 두어, 증가된 부분만 다투는 청구도 본문의 3년·5년
   안이면 `OrdinaryTimely`가 증명됐다. 조문은 그 부분의 기간을 따로 정하므로(안 날부터 90일·3개월, 2008~2010년은
   이의신청 등 기간) `OrdinaryTimely`에 넣었다. 2008~2010년 괄호의 범위는 [법리] 2012두12822(`increased_part`)다.
   `not_ordinaryTimely_of_past`에는 전제 `20110101 ≤ c ∨ ¬ ProvisoApplies w`가 더해졌다.
2. 원천징수대상자 괄호 제외: `WhForeignBar`가 `WhFiler` 밖에 있어 2020. 1. 1. 이후 지급분의 비거주자·외국법인도
   청구권자로 증명됐다. `WhFiler`에 `¬ WhForeignBar w ∨ w.whAgentUnable`을 넣었다.
3. 해제의 특별한 사정: 목표 `GroundBarred w`는 사실 하나와 평가적 원시 술어 하나(`laterYearOffset`)를 되풀이하는
   꼴이었고, `Ground`·`SubsequentOk`는 그 사정이 있어도 증명됐다. 판결들은 "후발적 경정청구사유가 될 수 없다"고
   하므로 `Ground`의 해제 사유에 `¬ GroundBarred w`를 넣고 목표에서 `GroundBarred w`를 뺐다. 부정 결론은
   `not_ground_of_barred` → `not_subsequent_of_not_ground`로 `¬ SubsequentOk w`를 끌어낸다. 판결들이 법인세에 관해
   말한 법리라 `levy = .corporate`로 한정했다(법인세가 아니면 `not_barred_of_levy`).
4. 제2항 제4호: "연동된 다른 세목"은 제19189호로 더해졌고 부칙 제5조 제2항에 따라 2023. 1. 1. 이후 결정·경정분부터다.
   `Event.linkedReassessment`를 `.linkedPeriod`와 `.linkedLevy`(날짜 요건 있음)로 나눴다.
5. `Levy.inheritance`("상속세" 전부)는 2014두46485의 법리보다 넓었다. `.inheritanceOfGift`로 좁혔다.
6. `rules.json`: `evaluative`에 `inNoticePeriod`, `whAgentUnable`, `rule_predicates`에 `addYears`, `addMonths`,
   `whole_text_fields`에 `increaseDate`, `doctrines`에 `increased_part`를 더했다.
7. 시범 2017두38812: `w.event = .forfeiture`의 구절을 배임수재 소득에 대한 추징금 납부임을 말하는 s16 구절로 바꿨다
   (종전 s15 구절은 "추징금을 모두 납부"만 말했다).

남긴 것: 요건 하나짜리 `allowed` 목표(`Ground w` 등)는 그대로 뒀다. 법원이 그 요건만 판단하고 환송한 쟁점에는
그 요건이 곧 결론이기 때문이다. 다만 `Ground w`가 `.linkedPeriod`(= `linkedExcess` 하나), `.attributionChange`·
`.mutualAgreement`·`.forfeiture`(= 사실 하나)에서는 전제 하나로 닫히므로 집계할 때 따로 봐야 한다.

## 2027-01 규칙 추가

기존 정의의 뜻은 바꾸지 않았다. `Event.suretyDebtorBankrupt`를 더하면서 `Ground`에 그 갈래를 더했다. 새 필드의 기본값은 모두 `none`이다.

| 규칙 | 근거 | 증명한 쟁점 |
|---|---|---|
| `OverstatedPrice`(약함) | 제1항 제1호, 2010두7970 | 2015두36003-1 |
| `OriginalOpenNoPeriod` | 법률 제7582호 부칙 제2항, 2011두4855, 2012두12822 s19 | 2012두12822-1(자기 법리) |
| `CustomsLate`, `RefusalNotDisposition` | 국세기본법 제3조 제2항, 구 관세법 제38조의3 제2항, 2003두7651, 2004두7993, 2012두27183 | 2014두44830-1(자기 법리 s13·s14), 2007두18284-1 |
| `Event.suretyDebtorBankrupt` | 85누968, 2009두22379, 2020두53699 s13·s14 | 2020두53699-1(자기 법리) |
| `ReviewableSubject`(약함) | 2007두1781(제1항 제2호·제3항) | 2007두21297-1, 2007두1781-1(자기 법리) |
| `PleaOpen`(약함) | 2002두9261, 2017두58991, 2021두39997 | 2010두13425-1, 2002두9261-1·2021두39997-1(자기 법리) |
| `ClaimUnderArticle` | 2001두10721 s8 | 2001두10721-1(자기 법리) |
| `ExclusionFilerClaim` | 2017두73068 s15, 종합부동산세법 제8조 제3항 | 2017두73068-1(자기 법리) |
| `WrongStart`(약함) | 2017두38812 s9 | 2017두38812-2(자기 법리) |

사람이 볼 점:

1. `Event.suretyDebtorBankrupt`는 85누968(양도소득의 성립에 영향 없음)과 2009두22379(산정기초의 변동)를 이어 `False`로 두었다. 둘을 이어 후발적 사유가 아니라고 한 판결은 2020두53699 자신뿐이다. 2002두2758은 원문을 찾지 못했다.
2. `OriginalOpenNoPeriod`는 과세기간이 없는 세목에만 쓴다. 과세기간이 있는 세목에도 제7582호 부칙 제2항이 같게 적용될 수 있으나(그러면 `Past`의 1년 갈래를 고쳐야 한다) 기존 정의라 건드리지 않았다.
3. `CustomsLate`는 후발적 사유를 든 청구를 다루지 않는다. 납세신고가 여럿이면 가장 늦은 날 하나로 옮겼다.
4. `RefusalNotDisposition`은 개별 세법에 다른 경정청구 규정이 없다고 본다.
5. `ReviewableSubject`, `PleaOpen`, `WrongStart`, `ClaimUnderArticle`은 법리 한 문장을 사실 한두 개에 적용한 것이다. 집계할 때 따로 봐야 한다.
6. 검토에서 고친 것: `OverstatedPrice`는 법인세·상속세·증여세를 뺐다(근거 판결이 양도소득에 관한 것). `RefusalNotDisposition`은 합산배제신고자를 뺐다(두 규칙이 함께 설 수 있었다). 물상보증인 사건은 파산만 사실로 받고 "구상권을 행사할 수 없게 되었다"는 뺐다. 2014두44830-1, 2012두12822-1, 2020두53699-1은 결론을 가르는 단계가 그 판결에서 처음 나온 것이라 자기 법리로 센다.
7. `ReviewableSubject`는 청구 대상만 보므로 청구권이 없어 `RefusalNotDisposition`이 서는 경우와 함께 설 수 있다. `ExclusionFilerClaim`도 `¬ Lawful`(제1항 문언의 청구권자가 아님)과 함께 설 수 있다. 앞의 것은 부분 목표라서, 뒤의 것은 `Lawful`이 이 법리를 담지 않아서다.

## 2027-01 강도 점검
증명된 33개 쟁점을 다시 읽었다. 튼튼함 10, 약함 23(법리 23, 그 가운데 1은 목표도), 내린 것 없음. 쟁점별로 남은 약점은 대장의 note에 있다.

바꾼 규칙
- 다툰 판단을 전제로 받던 7건(2005두7006, 2006두10023, 2006두13855, 2008두10133, 2011두16971-2, 2012두28254, 2017두41740)에서 그 전제를 모두 뺐다. 대신 사실 필드와 사건(`taxedDeal`·`suitDeal`, `dealVoided`, `SuretyFixed`, `windowOffset`, `.otherPeriodTiming`, `.badDebtDelayed`, `.otherCaseRuling`)에 법리를 붙였다.
- `FixedOtherwise`: 계약 무효의 확정, 연대보증채무의 확정(2008두10133)을 더했다.
- 횡령금: 스스로 지급한 경우와 몰수·추징 뒤 환부된 경우를 나누고, 실질적 경영자의 가담과 소득처분을 따로 사실로 받는다(`EmbezzlementTaxed`).
- "특별한 사정이 없는 한"을 `exceptional`로 드러냈다(몰수·추징, 횡령금 반환, 제2항 기간의 기산일). 이 사정을 단 목표는 약한 목표다.
- `ReviewableSubject`를 `RefusalReviewable`(청구권자가 기간 안에 한 청구의 거부)로 바꿨다. `LevyUnlawful`(몰수·추징 뒤의 과세처분은 위법)을 새로 두었다.

사람이 볼 점
1. 2006두13855-1은 대손세액 조문(s12)과 다른 판결의 법리를 이어 끌어냈다. 판결은 이유를 적지 않고 원심을 수긍했으므로 이 경로는 판결이 직접 말한 것이 아니다.
2. `SuretyFixed`는 구상해도 변제받을 가능성이 없을 것을 주채무자의 무자력으로만 본다. 다른 연대보증인에 대한 구상은 2008두10133이 환송 뒤의 심리로 넘겼다.
3. 2007두1781과 2007두21297은 같은 당사자의 사건인지 확인하지 못해 서로 근거로 세지 않았다.
4. 2014두5514(전원합의체)와 2012두8885는 일주일 사이에 선고되었지만 당사자와 사건이 달라 서로 근거로 세었다. 2021두35346은 2025두34152를 근거로 튼튼함이 되었다.
5. 2005두7006에는 원심과 제1심 판결문을 붙였다(날짜와 부과처분).

검토에서 바꾼 것
- 2011두4855-2: 목표(`OriginalOpen`)가 결론보다 좁아 약한 목표로 옮겼다. 원심과 갈린 곳은 감액경정 뒤에도 증액경정처분이 남아 있는지(s11)이고, 이것은 규칙에 없다.
