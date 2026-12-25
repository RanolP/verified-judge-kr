# acq7·pit94 미증명 쟁점 재검토 (2026-12-25)

기준 커밋 0fa06ef8. 에이전트 검토이고 사람 검토 전이다.

## 방법

- 미증명 77건(acq7 64, pit94 13)의 대법원 판결 원문(PRECEDENT_KR)을 모두 읽었다. 하급심 원문이 있는 20개 사건은 하급심도 읽었다.
- 반대 결론 시험: 결론이 있는 쟁점마다 옮긴 전제(findings·assessments)를 만족하면서 `rules.json`의 목표가 거짓인 World를 Lean으로 만들었다. 만들어지면 그 목표는 전제에서 나오지 않는다. 법원 쪽·반대 쪽 목표를 모두 시험했다. 결론이 없는(court_undetermined) 쟁점은 대상이 아니다.
- 새로 증명한 쟁점과 내린 쟁점은 없다. 규칙(Rules.lean)은 고치지 않았다. 미증명 사유 두 건을 고쳤다.

## 결과 요약

- 법원과 반대인 결론 자체(Liable·¬Liable·Taxable·¬Taxable)가 전제에서 강제되는 쟁점: 없다.
- 법원과 반대 방향의 약한 목표가 증명되는 쟁점: 2003두13342-1(Acquired w), 97누17674-1(LandItem w).
- 94누4356-1의 ¬TrustorLiable도 강제되지만 주식 사건에 걸리지 않는 목표라 뜻이 없다.

## 사람이 정할 것

1. 2006두19501-1: 2002. 10. 취득 내역만으로 그 전 최고비율을 49%로 볼 수 있는가. 찬성: 2심이 취득 경위를 순서대로 적었다. 반대: 그 전에 과점주주였던 적이 없다는 문장이 없다.
2. 2018두49376-1: 명의신탁·해지·명의개서 사실로 nameRecoveryOnly를 세울 수 있는가. 찬성: 1심 인정을 대법원이 받았다. 반대: nameRecoveryOnly는 평가 술어이고 곧 결론이다.
3. 2025두34929-1: s35(관리·처분 불가)·s36(자유로운 회수)을 trusteeStripped·trustorFreeRecall로 받는가. 찬성: 결론 문장(s30·s38)과 다른 문장이다. 반대: 두 필드를 묶은 부정이 곧 다툼이고 규칙도 이 판결에서 나왔다.
4. 다툼을 비껴가는 증명을 증명으로 셀 것인가(2011두532-1, 2017두64897-1, 2013두2778-1, 2015두57345-1, 91누10411-1, 97누7097-1). 찬성: 규칙상 결론·요건이 선다. 반대: 법원이 판단한 쟁점이 증명에 들어가지 않는다. 지금은 세지 않는 기존 기준을 유지했다.
5. 2003두4331-1: '소유권을 취득' 서술과 등록세 납부를 등기 사실(registeredOwn)로 볼 것인가. 찬성: 문맥상 이전등기를 가리킨다. 반대: 등기를 직접 말한 문장이 없다.
6. 2001두11090-1: 분양처분 고시 전이라는 사안 구조로 ¬allotmentNotified를 받을 것인가. 찬성: 다툼이 고시 전 시점이다. 반대: 그렇게 말한 인정 문장이 없다.
7. 91누10411-1: 원인을 nomineeRecovery로 적는 것. 찬성: 등기원인이 명의신탁해지다. 반대: 공유물분할과 가르는 것이 다툼이다.
8. 94누4356-1: 신주 인수 사실에서 fromShareholder=False를 적는 것. 찬성: 신주 인수는 주주로부터의 취득이 아니라는 것은 문언상 사실이다. 반대: '주주 또는 사원으로부터'의 해석이 다툼이고 판결에 일반 법리 문장이 없다.
9. 98두205-1: ¬aimsAtRealty(s8)를 판단 전제로 받을 것인가. 찬성: 결론 문장(s9)과 다르고 이 전제로 ¬Taxable이 선다. 반대: s8은 '해당하지 아니한다'까지 한 문장에서 말해 결론을 되풀이한다.

## 쟁점별

'읽음'은 대법원 원문 외에 하급심도 읽은 경우만 '+하급심'이다. 적힌 사유 전문은 각 대장의 `unproved_reason`에 있다. 규칙 공백(rule_gap)의 빠진 조문도 거기에 있고, 조문 번호가 적히지 않은 것은 이번에 번호를 새로 확인하지 않았다.

### acq7

| 쟁점 | 결론 | 분류 | 원문 | 판정 |
|---|---|---|---|---|
| 2000두2204-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2000두7896-1 | liable | vocab_gap | 대법원+하급심 | 유지. 2심도 원고 명의 보존등기와 주택분양보증 경위를 적음. 원인 값만 없음 |
| 2000두9311-2 | notLiable | no_facts | 대법원 | 유지. 원심은 "등기 경료 여부에 관계없이"라고만 함 |
| 2001두11090-1 | notLiable | no_facts | 대법원 | 유지. 분양처분이 없었다는 문장 없음. 사람 결정 6 |
| 2001두2638-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 2002두5115-1 | notLiable | no_facts | 대법원 | 사유 유지 |
| 2003두13342-1 | notLiable | rule_gap | 대법원 | 유지. 반대 방향의 약한 목표 Acquired w가 prescriptionDone만으로 증명됨. Liable은 강제되지 않음 |
| 2003두4331-1 | liable | no_facts | 대법원 | 유지. "소유권을 취득"은 판단 문장. 사람 결정 5 |
| 2004두6426-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 2005두2261-1 | notLiable | rule_gap | 대법원 | 사유 유지 |
| 2006두19501-1 | liable | no_facts | 대법원+하급심 | 유지. 2심에 49%→95%와 취득일은 있으나 그 전 기간의 최고비율 문장은 없음. 사람 결정 1 |
| 2007두20195-1 | notLiable | other | 대법원+하급심 | 유지. 2심의 "같은 회원권" 경위로 paidEarlier를 세우려면 다툼이 된 동일성 판단이 필요 |
| 2008두19468-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 2010두1804-1 | notLiable | rule_gap | 대법원+하급심 | 사유 유지 |
| 2010두2395-1 | liable | no_facts | 대법원+하급심 | 유지. 가액 증가는 처분청 판단과 결론에만 나옴 |
| 2010두8669-1 | notLiable | other | 대법원 | 사유 유지 |
| 2011두27551-1 | liable | rule_gap | 대법원+하급심 | 사유 유지 |
| 2011두532-1 | notLiable | rule_gap | 대법원+하급심 | 유지. ¬Liable은 registeredEarlier만으로 증명됨(Lean 확인). 그 전제가 다툼을 비껴감. 사람 결정 4 |
| 2012두19229-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 2012두28414-1 | notLiable | other | 대법원+하급심 | 유지. 2심은 대법원과 반대로 3자간 명의신탁으로 봄. 당사자 확정이 다툼 그 자체 |
| 2013두18018-1 | notLiable | other | 대법원 | 사유 유지 |
| 2013두2778-1 | liable | other | 대법원+하급심 | 유지 / 약한 목표 Acquired는 원문의 취득 원인·등기(또는 대금 지급) 사실로 서지만(Lean 확인) 다툼을 비껴감. 사람 결정 4 |
| 2015두57345-1 | liable | rule_gap | 대법원+하급심 | 유지 / 약한 목표 Acquired는 원문의 취득 원인·등기(또는 대금 지급) 사실로 서지만(Lean 확인) 다툼을 비껴감. 사람 결정 4 |
| 2016두42487-1 | liable | rule_gap | 대법원 | 사유를 고침: 다툼은 지특법 §54① 경감이고 그 규칙이 없음 (no_facts→rule_gap) |
| 2016두44391-1 | liable | other | 대법원 | 사유 유지 |
| 2017두35844-2 | liable | no_facts | 대법원 | 사유 유지 |
| 2017두38058-1 | liable | other | 대법원 | 사유 유지 |
| 2017두64897-1 | notLiable | other | 대법원 | 유지. ¬ByPayment는 평가 ¬buyerParty만으로 증명됨(순환). 사람 결정 4 |
| 2017두74672-1 | liable | rule_gap | 대법원+하급심 | 사유 유지 |
| 2018두44753-1 | notLiable | other | 대법원+하급심 | 사유 유지 |
| 2018두49376-1 | notLiable | other | 대법원+하급심 | 유지. 1심에 명의신탁·해지, 2심에 주주명부 기재 사실이 있으나 명의회복 여부는 평가. 사람 결정 2 |
| 2019두53075-1 | liable | rule_gap | 대법원+하급심 | 사유 유지 |
| 2019두53075-2 | liable | other | 대법원+하급심 | 유지. 하급심에 분양면적 표가 있으나 비조합원용 귀속은 법리 적용 결과 |
| 2020두49324-2 | undetermined | court_undetermined | 대법원+하급심 | 사유 유지 |
| 2025두33508-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 2025두34929-1 | notLiable | other | 대법원+하급심 | 유지. 사람 결정 3 |
| 2025두35008-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2025두35070-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2025두35801-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 75누233-1 | liable | no_facts | 대법원 | 사유 유지 |
| 75누253-1 | liable | no_facts | 대법원 | 사유 유지 |
| 78누204-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 78누288-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 78누333-1 | notLiable | other | 대법원 | 사유 유지 |
| 79누136-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 79누136-2 | liable | no_facts | 대법원 | 사유 유지 |
| 79누257-1 | liable | no_facts | 대법원 | 사유를 고침: 빠진 것은 규칙이 아니라 priorMax·corpHasProperty·canExercise (rule_gap→no_facts) |
| 81누242-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 82누215-1 | notLiable | other | 대법원 | 사유 유지 |
| 82누515-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 84누131-1 | notLiable | rule_gap | 대법원 | 사유 유지 |
| 84누188-1 | notLiable | other | 대법원 | 사유 유지 |
| 85누10-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 87누917-1 | liable | no_facts | 대법원 | 사유 유지 |
| 89누6853-1 | notLiable | rule_gap | 대법원 | 사유 유지 |
| 91누10411-1 | liable | other | 대법원 | 유지. 사람 결정 7 / 약한 목표 Acquired는 원문의 취득 원인·등기(또는 대금 지급) 사실로 서지만(Lean 확인) 다툼을 비껴감. 사람 결정 4 |
| 91누6399-1 | liable | rule_gap | 대법원 | 사유 유지 |
| 92누11138-1 | notLiable | rule_gap | 대법원 | 사유 유지 |
| 94누4356-1 | notLiable | other | 대법원 | 유지. 사람 결정 8 |
| 97누7097-1 | liable | rule_gap | 대법원 | 유지 / 약한 목표 Acquired는 원문의 취득 원인·등기(또는 대금 지급) 사실로 서지만(Lean 확인) 다툼을 비껴감. 사람 결정 4 |
| 98두11496-1 | liable | vocab_gap | 대법원 | 사유 유지 |
| 98두11731-2 | notLiable | rule_gap | 대법원+하급심 | 사유 유지 |
| 98두7619-1 | notLiable | other | 대법원 | 사유 유지 |
| 99두6897-1 | liable | no_facts | 대법원 | 사유 유지 |

### pit94

| 쟁점 | 결론 | 분류 | 원문 | 판정 |
|---|---|---|---|---|
| 2006두10177-1 | lawful | no_facts | 대법원 | 사유 유지 |
| 2006두18041-1 | lawful | no_facts | 대법원 | 사유 유지 |
| 2007두11092-1 | undetermined | court_undetermined | 대법원+하급심 | 사유 유지 |
| 2010두11948-3 | lawful | no_facts | 대법원+하급심 | 사유 유지 |
| 2010두20164-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2010두26858-1 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2011두18557-1 | unlawful | rule_gap | 대법원+하급심 | 유지. 사업이 아니라고 가정하면 Taxable이 따름. 처분의 위법은 과세대상 자산·세율을 잘못 잡은 것이라 지금 술어로 표현 못 함 |
| 2012두7400-1 | lawful | no_facts | 대법원 | 사유 유지 |
| 2012두7400-2 | undetermined | court_undetermined | 대법원 | 사유 유지 |
| 2012두7400-3 | lawful | no_facts | 대법원 | 사유 유지 |
| 2014두12116-1 | lawful | no_facts | 대법원 | 사유 유지 |
| 97누17674-1 | unlawful | other | 대법원 | 유지. ¬Taxable은 평가 a1로 증명됨(순환). 한편 법원과 반대 방향의 약한 목표 LandItem w도 증명됨 |
| 98두205-1 | unlawful | rule_gap | 대법원 | 유지. ¬Taxable은 옮긴 전제로 증명됨(Lean 확인). a1(s8)이 결론과 겹침. 사람 결정 9 |
