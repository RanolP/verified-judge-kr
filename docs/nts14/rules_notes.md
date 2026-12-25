# nts14 규칙 설계 메모 (국세기본법 §14 실질과세)

에이전트 한 명이 설계하고 옮겼다. 다른 에이전트의 검토도 사람 검토도 없다.

## 순환 판정 기준 (영역 전체에 똑같이 적용)

이 영역은 다툼 자체가 "명의와 실질의 괴리", "지배·관리", "가장행위", "거래의 실질", "조세회피 목적" 같은 성격 판단이다. 아래 기준으로 가른다.

1. 결론을 가르는 성격 규정(실질 귀속자, 지배·관리, 가장행위, 거래의 실질, 조세회피 목적, 사업성, 명의상의 당사자)은 `findings`에 넣지 않는다. 호칭("명의상", "형식상")에서 요건을 끌어내지 않는다.
2. 다음은 증명으로 치지 않고 `rule_gap` 미증명으로 둔다.
   - 법원의 판단 하나가 곧 결론인 것(거래의 실질이 X다 → X로 과세 적법).
   - 목표가 받은 판단들을 그대로 묶은 모양인 것. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배·관리자, 조세회피 목적)은 원자 사실로 푸는 일반 법리가 판결문에 없다("제반 사정을 종합"). 세 판단을 받아 귀속을 내면 이 모양이다.
3. 판단 전제를 쓰는 증명은, 그 판단이 결론보다 낮은 요건 하나이고 나머지(수치 비교, 기간, 다른 요건)가 인정사실과 조문에서 나올 때만 한다.
4. 조문이나 판결문의 일반 법리가 원자 사실만으로 결론을 내면 증명한다.
5. 판단 전제를 가진 미증명 쟁점에는 결론을 되풀이하는 판단을 `assessments`에 적지 않는다. 결론보다 낮은 판단만 적는다.

## 규칙

- `Rules.lean`의 `[법리]` 정의가 판례 법리이고 나머지가 조문이다. 판례 법리의 "특별한 사정이 없는 한"은 본문 요건에 넣지 않았다(없음을 전제로 삼을 수 없다). 그 예외가 다툼이 된 쟁점은 증명하지 않는다.
- §14① 2008두8499 법리(`ControlDoctrine`)는 어휘로만 두었고 증명 목표로 쓰지 않는다(위 2). 2012. 1. 19. 뒤의 법리다.
- §14③은 2008. 1. 1. 시행(법률 제8830호, 적용례 없음). 그 전 거래의 재구성을 판례가 ①②나 가장행위로 인정한 것과의 관계는 조문으로 정해지지 않는다. 날짜로 자동 배제하는 증명은 하지 않는다.

## 구별과 우선순위

- `taxed`(다툰 처분이 과세한 사람): `BorrowedNameOperatorTaxable`과 `NameLenderNotTaxpayer`는 나머지 본문이 같다. 과세받은 사람이 배후자면 적법, 명의자면 위법이다. `TitledNonSellerNotTransferor`와 `TrusterOwnSaleTaxable`도 같은 방식으로 가른다.
- 특정인의 납세의무를 말하는 규칙은 `taxed`를 요구한다(검토에서 추가). `holder`: `EstimatedBonusToCEO`, `ForgedShareholderNotLiable`, `JointBusinessTaxedByShare`, `OwnerAuctionIsTransfer`, `RevertedBeforePaymentNotTransferor`, `BondIssuerLentToRelated`. `behind`: `PatentIncomeToIndividual`, `TrusterNotTransferor`. 같은 사실에서 과세 상대가 바뀌면 결론이 달라지는 곳이 여기다(예: 합의해제 뒤 소득을 돌려받은 상대방에게 과세하면 적법이다).
- 넣지 않은 규칙: 결론이 과세 상대와 무관한 것(`NoConsiderationNotTransfer`, `BonusShareNotDeemedGift`, `NoOligopolyIncrease`, `GainExceedsActualPrice`, `PaidSaleNotInEstate`, `SubsidiaryAssetSaleNotExempt`, `InheritanceNotDoubleTaxed`, `FalseSupplierNotDeductible`)과, 과세 상대를 적은 구절이 없는 `PropertyManagerNotTransferor`(83누633은 재산관리인인 원고의 취소소송이라고 읽는다).
- `OwnerAuctionIsTransfer`(소유자 `owned`)와 `RevertedBeforePaymentNotTransferor`(명의자 `titled`, 대금 완납 전 합의해제): 소유자인지 명의만 있는지로 갈린다. 두 사실이 함께 주어지면 결론이 충돌하며 조문상 우선순위는 없다.
- `GainExceedsActualPrice`(실지가액이 상한)와 기준시가 결정 사유(소득세법 시행령 §170④)의 관계: 시행령 §170④의 기준시가 결정 사유를 따지는 쟁점(83누693, 미증명)과, 소송에서 판명된 실지거래가액을 따르라는 법리(84누2)의 관계를 조문으로 정하지 못했다. `GainExceedsActualPrice`는 상한을 넘는 한도만 말하는 약한 목표다.

## 나중에 달라진 법리

- 91누13571은 법률의 개별 부인규정 없이는 거래를 부인할 수 없다고 했다. 2008. 1. 1. 국세기본법 §14③ 신설로 범위가 달라졌다. 이 법리로 증명한 쟁점은 없다.
- 실질 귀속 법리는 2012. 1. 19. 2008두8499 전원합의체 이후 구체화됐다. 이 법리로 증명한 쟁점은 없다.

## 조문 대조 (검토에서 다시 함)

legalize-kr에서 사건 시점에 **시행 중인** 버전(파일 머리의 시행일자)을 읽고, 그 공포번호의 부칙에 해당 조문의 적용례가 따로 없는지 보았다(일반 적용례의 해석까지 따지지는 않았다). 국세기본법 §14는 versions.md.

| 조문 | 기준일 | 버전(법령번호, 시행일, commit) | 쓰는 규칙 |
|---|---|---|---|
| 소득세법 §4③ | 1976-12-06 / 1982 | 제2796호 1976-01-01 cae39569 / 제3472호 1982-01-01 8c7e9dd1 | NoConsiderationNotTransfer, OwnerAuctionIsTransfer |
| 소득세법 §56 | 1977·1978 | 제2933호 1977-01-01 877a3b44 / 제3098호 1978-12-05 2b9a8836 (같은 문언) | JointBusinessTaxedByShare |
| 소득세법 §7 | 1981-06-09 | 제3274호 1981-01-01 9dc68a72 | TitledNonSellerNotTransferor |
| 소득세법 §95·§96·§98 | 1992-11-30 | 제4281호 1991-01-01 696974e1 | TrusteeFilingNotCounted |
| 변리사법 §3 | 1997-12-31 | 제4541호 1993-03-06 f29aaf4d. 개정 제6225호는 2000-07-01 시행(§3은 2001-01-01) | PatentIncomeToIndividual |
| 지방세법 §105⑥ | 2007-03-30 | 제8147호 2007-01-01 35f47c4d | NoOligopolyIncrease |
| 지방세법 시행령 §78②③ | 2007-03-30 | 제19958호 2007-03-28 a3743d5326d | NoOligopolyIncrease |
| 상속세및증여세법 §45조의2 | 2007-12-30 | 제8347호 2007-04-11 20a93295 | BonusShareNotDeemedGift |
| 법인세법 시행령 §106②(①1 포함) | 2001-12-31 | 제17338호 2001-08-14 1232dc28 | EstimatedBonusToCEO |
| 부가가치세법 §17②1 | 1990-03-25 | 제4164호 1990-01-01 779e94fa | FalseSupplierNotDeductible |
| 상법 §469·§478·§491 | 1993-04-13 | 제4470호 1993-01-01 703a8e2c | BondIssuerLentToRelated |
| 법인세법 §59의2 | 1990-03-26 | 제4165호 1990-01-01 80e126e2 | (95누13838 판결의 전제) |

파일 경로(LEGALIZE_KR 아래): `kr/소득세법/법률.md`, `kr/변리사법/법률.md`, `kr/지방세법/법률.md`·`시행령.md`, `kr/상속세및증여세법/법률.md`, `kr/법인세법/법률.md`·`시행령.md`, `kr/부가가치세법/법률.md`, `kr/상법/법률.md`. 판본은 표의 commit으로 `git show <commit>:<경로>`.

규칙 주석의 개정 전후 표시: §4③ 신설 판본 제2705호 1974-12-24 9ef59f77 (rules.json statutes), 지방세법 제8835호 2007-12-31 공포·2008-01-01 시행 dd5847fada0, 시행령 제21975호 2010-01-01 8f75aaf8cc7, 국세기본법 제8830호는 versions.md.

앞 표에 있던 지방세법 제8260호(2008-01-20 시행), 상법 제5053호, 소득세법 제4520호(1993-01-01 시행)는 사건 뒤에 시행된 버전이라 바꿨다.

확인 못 함: 구 상속세법 §7의2(90누7838)·§32의2(98두17937), 구 조세감면규제법 §67의3(95누13838). `kr/`에 상속세법·조세감면규제법 폴더가 없고, `상속세및증여세법` 이력은 1996-12-30, `조세특례제한법` 이력은 1998-12-28부터다. 82누138·82누139 원문의 기준시가 상한 법리는 인용 판결의 설명으로만 보았다. 조세조약 원문은 보지 않았다.

## 한 쟁점에만 쓰는 목표 규칙 (16개, 모두 유지)

| 근거 | 규칙 |
|---|---|
| 조문 | JointBusinessTaxedByShare(§56), NoConsiderationNotTransfer(§4③) |
| 조문 + 판결의 일반 법리 | EstimatedBonusToCEO, NoOligopolyIncrease, FalseSupplierNotDeductible, PatentIncomeToIndividual, BondIssuerLentToRelated, NameLenderNotTaxpayer |
| 판결의 일반 법리 | ForgedShareholderNotLiable, BonusShareNotDeemedGift, PropertyManagerNotTransferor, TrusteeFilingNotCounted, RevertedBeforePaymentNotTransferor, PaidSaleNotInEstate |
| 그 판결의 사안에 가깝게 맞춤 | InheritanceNotDoubleTaxed(`deemedGiftToThirdTaxed`), SubsidiaryAssetSaleNotExempt(가정형 적용 문장, 93누12275 인용) |

`TrusterOwnSaleTaxable`은 `TrusteeFilingNotCounted`의 일부로만 쓴다.

## 검토에서 적어 둔 좁은 곳

- `PaidSaleNotInEstate`: 90누3393은 "상속개시일 1년 이전에 실질적으로 처분"을 말하고, 중도금까지 치른 사례를 제외 대상으로 든다. 규칙은 그보다 강한 "잔금 완납"을 충분조건으로만 쓰고 1년 요건은 담지 않았다. 90누7838 s8은 "상속개시 이전"이라고만 한다.
- `FalseSupplierNotDeductible`: "시공하고 대금을 받은 사람이 실제 공급자"라는 단계가 규칙 안에 있다. 이 말은 96누617 s21(이 사건 적용)에 있고, 주석이 든 90누73은 공급자 명칭이 사실과 다름을 알면 공제할 수 없다고만 한다. 96누617 s18의 일반 법리는 "실제로 공급하는 주체"까지만 말한다. 하수급인도 이 요건을 채울 수 있어 넓다(사람이 볼 것). s21이 인용한 96누4466은 원문 저장소에서 찾지 못했다.
- `JointBusinessTaxedByShare`: §56의 공유·합유 갈래가 없고 출자까지 요구한다.
- `TrusterNotTransferor`: 법리는 "환원되지 않으면"인데 소송 뒤 회수라는 한 모양만 담는다.
- `TrusterNotTransferor`의 `recoveredByLitigationLater`를 사실 `recoveredByLitigation`과 평가 `recoveryTookLong`으로 나눴다. "상당한 시간"(2012두10710 s11)은 기준 기간이 없는 정도의 평가라 법원의 판단을 전제로 받는다. 이 법리(`litigation_recovery`)의 출처는 2012두10710뿐이고, 98두7084-1은 뒤 판결 법리로 한 증명이다. 98두7084 s9에는 "상당한"이라는 말이 없어 "2년 이상이 경과한 뒤에야"를 그 평가로 읽었다(사람이 볼 것).
- `JointPrepaidApportioned`(82누33-2)는 지웠다. 근거 문장이 이 사건 사실과 세액을 넣은 결론 문장이었다.

## 사람이 정할 것 (상태를 유지해 둠)

근거 문장 번호와 양쪽 논거는 작업 보고에도 적었다.

1. 실질 귀속 판단 묶음 16개 쟁점을 판단 전제를 쓴 증명으로 셀지 (현재 rule_gap).
2. 가장행위·부당성 판단(2010두1385, 2022두67630, §14③ 사건)을 "법리 + 판단 전제"로 인정할지 (현재 미증명).
3. "책임과 계산으로 경영"을 사실로 볼지 (86누602, 87누362, 88누25, 89누992, 82누33-1; 현재 사실).
4. 증명책임 규칙을 둘지 (84누505-1, 89누657-2, 2018두35025, 91누13571-3, 2011두9935-2; 88누10329-1도 연결).
5. `old_expect`와 다른 7개의 결론 (현재 결론 없음).
6. 한 번만 쓰는 목표 규칙 16개 유지 여부 (현재 유지).
7. 94누6840-3: s15의 "단순한 교환은 실지거래가액을 알 수 없다"(92누14472 인용) 법리와 s16의 "단순한 교환임이 명백"으로 증명할지. 찬성: 법리가 일반 문장이고 시가감정·정산 유무라는 구체 기준이 있으며 s16은 "원심이 적법하게 인정한 사실"을 든다. 반대: s16의 "가치적 교환이 아닌 단순한 교환"은 다툼의 성격 판단이고, 상한 다툼만 정해 처분 전체에는 약한 목표가 된다. 현재 rule_gap.

## 전문 점검(2026-12-25, ct_a4237e21)

- 증명 31건의 상태는 그대로다. 전제의 인용 구절만 고쳤다: 2001두7855-1 f1, 83누633-1 f1, 94누1234-1 f4, 97누18462-1 f2,
  98두17937-2 f2.
- 2005두8030-2의 `EstimatedBonusToCEO`는 법인등기부상 대표이사만 본다. 같은 판결에서 대표자 해당(명목상 대표, 특례규정)이
  다투어졌으므로, 이 증명은 "실제 귀속을 묻지 않는다"(상고이유 2)만 말한다(사람이 볼 것).
- 97누18462-1은 미증명(`no_facts`)으로 내렸다(ct_2bcce4ff, 증명 31→30). `lentToRelated`는 특수관계인에 대한 대여인데
  "특수관계"는 s8의 원고 주장 소개 안에만 있고 법원의 인정 문장이 없다. "관계회사 대여금"은 회계처리 사실이다.
  영역 밖의 `docs/fulltext_review_cit25_cit34_pit17_nts14.md`, `docs/cross_area_consistency.md`, `docs/ledger_progress.md`는
  강등 전 상태(증명)를 적고 있다. 현재 수치는 `docs/nts14/ledger_summary.json`이다.
