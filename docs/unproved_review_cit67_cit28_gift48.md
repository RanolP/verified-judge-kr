# 미증명 쟁점 검토: cit67·cit28·gift48

판정은 에이전트의 것이고 사람 검토 전이다. 대상은 미증명 129건(cit67 50, cit28 63, gift48 16)으로, 부분 증명 10건을 포함한다. **전문을 못 본 쟁점이 67건 있다(아래 목록).** 대장 상태가 바뀐 미증명 쟁점도 없다.

## 읽은 방식

판결 원문은 대장의 `sentences`로 읽었다. 14자 이하 문장, 당사자 표시, 주문 머리 문장 일부는 뺐다. `lower_sources`의 하급심 판결은 이번에 전문을 다시 읽지 않았다.

- 전문을 읽음 62건: no_facts 26건, vocab_gap 4건, other 7건, court_undetermined 25건.
- **전문을 못 본 쟁점 67건**: rule_gap 66건과 2011두21447-1. 마감(13:10 KST)까지 분량을 다 읽지 못했다. 앞선 발췌 판독(긴 문장은 앞 170자와 뒤 110자, 문장이 많은 사건은 일부 문장만)만 했으므로, 표에서 `[전문 미독]`인 줄의 판정은 그 범위 안의 것이고 확정으로 읽으면 안 된다. 2011두21447-1은 s5~s102만 읽고 그 뒤 별개·반대·보충의견 부분은 읽지 않았다.

전문 미독 목록:

- cit67 (23): 2001두403-1, 2002두1854-1, 2002두1854-2, 2002두9254-1, 2006두11620-3, 2006두187-1, 2007두11382-1, 2007두11382-2, 2007두20959-1, 2007두23323-1, 2009두2887-2, 2009두9307-1, 2010두7796-1, 2011두30205-1, 2016두57298-2, 82누229-1, 82누239-1, 82누339-1, 85누556-1, 86누897-1, 90누1472-1, 91누5303-1, 94누149-1
- cit28 (36): 2000두4989-2, 2000두5968-1, 2002두11479-1, 2002두11479-2, 2002두4068-1, 2003두7651-1, 2005두9415-1, 2005두9552-1, 2006두1098-1, 2006두1647-1, 2007두18017-1, 2007두23309-2, 2007두5646-1, 2010두19294-1, 2011두16971-1, 2011두16971-2, 2014두44342-1, 2017두36045-1, 91누11643-2, 91누1950-1, 92누3854-1, 96누19215-1, 96누19215-2, 96누3906-4, 96누4886-1, 97누10154-1, 97누11812-2, 97누14163-1, 97누3736-2, 97누4036-1, 97누4036-2, 98두13102-1, 98두2539-1, 98두2539-2, 98두7916-1, 99두3379-1
- gift48 (8): 2012두22706-1, 2025두30806-1, 91누9046-1, 92누17716-1, 96누10461-1, 96누3494-1, 96누7700-1, 2011두21447-1

## 반대 결론 시험

전제(findings·assessments)가 옮겨진 85건을 시험했다. 전제가 없는 44건은 시험 대상이 아니다.

- 쟁점마다 전제를 모두 만족하고 술어가 참인 세계와 거짓인 세계를 찾아, 그 술어 값을 Lean 4.15.0 예제로 확인했다. 모형 탐색은 Python으로 했고 판정은 Lean 컴파일로 했다. 모든 예제가 오류 없이 컴파일됐다.
- 세 영역 모두 `Rules.lean`의 결론 술어를 두루 시험했다. cit28은 전제가 있는 48건에 술어 21개를 시험했다(모형 예제 1923개, 강제 정리 93개). 표의 "양방향 모형 N개"는 두 값의 모형이 모두 있는 술어 수다.
- 한 방향 모형을 찾지 못한 술어는 `∀ w, Findings w → Assessments w → (¬)P w`를 따로 증명했다("전제에서 따라 나옴").
- 표의 첫 항목은 법원과 반대 결론에 해당하는 주 술어다. 주 술어는 전제의 종류를 보고 검토자가 골랐다. 여러 술어를 함께 쓴 목표(논리곱)는 따로 시험하지 않았다.

## 반대 결론이 증명되는 쟁점

**cit67 94누149-1** 하나다. 인정사실 `position = receiver`에서 `¬ Representative w`(따라서 `¬ ActiveRep w`)가 증명된다. 법원은 공익적 수탁자의 지위에서 벗어난 관리인을 대표자와 같이 취급했다(s23). 규칙의 `Representative`에는 관리인이 없고, 그 예외는 별도의 `ReceiverRep`에만 있다. `Chargeable`은 전제만으로 거짓이 되지 않는다(참인 모형이 있다).

예외의 내용(수탁자 지위 이탈)은 이 판결의 것이다. 92누3120의 "특별한 사정이 없는 한"은 예외가 있다는 근거일 뿐 내용은 말하지 않아, 규칙은 고치지 않고 표시만 한다.

## 법원 방향으로만 서는 것

cit28 2000두4989-2(`¬RealtyTarget`), 2007두23309-2·2011두16971-2·2013두20127-1·2017두36045-1(`¬LoanTarget`), 96누4886-1(`¬RealtyTarget`) 등은 법원 방향 결론이 전제에서 따라 나온다. 다툰 판단이나 그 결론을 전제로 받았기 때문이라 증명으로 치지 않았다. 새로 증명됨으로 올린 쟁점은 없다.

## cit67

| 쟁점 | 분류 | 판정 | 근거 문장 | 반대 결론 시험 |
|---|---|---|---|---|
| 2001두403-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s11 | 전제 없음(시험 대상 아님) |
| 2002두1854-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8,s9 | 전제 없음(시험 대상 아님) |
| 2002두1854-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | 전제 없음(시험 대상 아님) |
| 2002두9254-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s12~s18 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 17개; 전제에서 따라 나옴: Insider, EmployeeRetention, Representative, ¬ReceiverRep, ¬ActualChargeable, ¬ActualDividend |
| 2003두1059-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s35,s36 | 전제 없음(시험 대상 아님) |
| 2003두15300-1 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s11 | 전제 없음(시험 대상 아님) |
| 2005두10644-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s15,s16 | 전제 없음(시험 대상 아님) |
| 2006두11620-3 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s44~s50 | 전제 없음(시험 대상 아님) |
| 2006두187-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10~s15 | 전제 없음(시험 대상 아님) |
| 2006두187-3 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s26 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 19개; 전제에서 따라 나옴: Insider, Representative, ¬ReceiverRep, ¬ActualDividend |
| 2007두11382-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s11,s12,s18~s21 | 전제 없음(시험 대상 아님) |
| 2007두11382-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s15 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 23개 |
| 2007두1439-2 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s22 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 20개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 2007두20959-1 | rule_gap·부분 | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8~s11 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 16개; 전제에서 따라 나옴: Insider, ¬EmployeeRetention, Outflowed, ¬ReplacedRep, ¬ReceiverRep, ActualChargeable, ¬ActualDividend |
| 2007두23323-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s11 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 22개; 전제에서 따라 나옴: RecoveryPremised |
| 2009두2887-2 | rule_gap·부분 | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s14~s19 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 14개; 전제에서 따라 나옴: Insider, ¬EmployeeRetention, Outflowed, ¬RecoveryPremised, Representative, ¬ReceiverRep, Chargeable, ActualChargeable, ¬ActualDividend |
| 2009두9307-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 22개; 전제에서 따라 나옴: AmendmentRetentionBarred |
| 2010두11108-2 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s17 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 23개 |
| 2010두20805-1 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s11,s12 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 16개; 전제에서 따라 나옴: Insider, ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention, Representative, ¬ReceiverRep, ¬ActualDividend |
| 2010두382-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s7,s9,s10 | 법원 결론 미정(반대 방향 없음); 양방향 모형 21개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬InKindRetention |
| 2010두7796-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s11,s12 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 20개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 2011두30205-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10,s11 | 전제 없음(시험 대상 아님) |
| 2013두611-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s13,s14 | 전제 없음(시험 대상 아님) |
| 2013두611-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s23,s24 | 전제 없음(시험 대상 아님) |
| 2014두45246-2 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s18~s20 | 전제 없음(시험 대상 아님) |
| 2016두57298-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | 전제 없음(시험 대상 아님) |
| 2016두57298-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s19~s21 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 22개; 전제에서 따라 나옴: RecoveryPremised |
| 2017두51310-2 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s21,s22 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 19개; 전제에서 따라 나옴: Outflowed, ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 81누6-2 | other | 유지. 표시: 선수금반환 사실 문장은 보이는 부분에서 확인하지 못함 | s9~s12 | 전제 없음(시험 대상 아님) |
| 82누229-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s17~s23 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 18개; 전제에서 따라 나옴: Insider, Representative, ¬ReceiverRep, Chargeable, ¬ActualDividend |
| 82누239-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8 | `Chargeable` 증명 안 됨(`¬Chargeable` 모형); 양방향 모형 21개; 전제에서 따라 나옴: ¬DebtRetention, ¬InKindRetention |
| 82누339-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10,s11 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 23개 |
| 85누556-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s11~s18 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 19개; 전제에서 따라 나옴: Outflowed, ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 86누732-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s10~s13 | 법원 결론 미정(반대 방향 없음); 양방향 모형 20개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 86누897-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 19개; 전제에서 따라 나옴: Outflowed, ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 89누152-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | 법원 결론 미정(반대 방향 없음); 양방향 모형 20개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 90누1472-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8,s11~s14 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 23개 |
| 90누3751-2 | vocab_gap | 유지. 사유·분류가 원문·규칙과 맞음 | s14,s16 | 전제 없음(시험 대상 아님) |
| 91누4133-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s9 | 전제 없음(시험 대상 아님) |
| 91누5303-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9,s10 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 20개; 전제에서 따라 나옴: ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention |
| 92누6747-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | 전제 없음(시험 대상 아님) |
| 92누7771-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s10,s14 | 법원 결론 미정(반대 방향 없음); 양방향 모형 16개; 전제에서 따라 나옴: Insider, ¬NominalDebtRetention, ¬DebtRetention, ¬InKindRetention, Representative, ¬ReceiverRep, ¬ActualDividend |
| 93누7211-1 | vocab_gap | 유지. 사유·분류가 원문·규칙과 맞음 | s21,s33 | 전제 없음(시험 대상 아님) |
| 94누149-1 | rule_gap | [전문 미독] 유지. 표시: 아래 '반대 결론' 참조 | s21~s24 | **반대 방향이 증명됨: `¬ Representative`** (법원은 이 관리인을 대표자와 같이 취급); 양방향 모형 17개; 전제에서 따라 나옴: Insider, ¬Representative, ¬ReplacedRep, ¬ActiveRep, ReceiverRep, ¬ActualDividend |
| 95누9365-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s8,s9 | `¬Chargeable` 증명 안 됨(`Chargeable` 모형); 양방향 모형 19개; 전제에서 따라 나옴: Insider, Representative, ¬ReceiverRep, ¬ActualDividend |
| 97누19151-1 | vocab_gap | 유지. 사유·분류가 원문·규칙과 맞음 | s8,s9 | 전제 없음(시험 대상 아님) |
| 97누9666-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s17,s18 | 전제 없음(시험 대상 아님) |
| 97누9666-2 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s8,s13 | 전제 없음(시험 대상 아님) |
| 98두16347-2 | other | 유지. 사유·분류가 원문·규칙과 맞음 | s22 | 전제 없음(시험 대상 아님) |
| 98두7350-2 | vocab_gap | 유지. 사유·분류가 원문·규칙과 맞음 | s21 | 전제 없음(시험 대상 아님) |

## cit28

| 쟁점 | 분류 | 판정 | 근거 문장 | 반대 결론 시험 |
|---|---|---|---|---|
| 2000두1416-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s9~s19 | 전제 없음(시험 대상 아님) |
| 2000두4873-1 | court_undetermined·부분 | 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13,s15 | 법원 결론 미정(반대 방향 없음); 양방향 모형 20개; 전제에서 따라 나옴: MainDealer |
| 2000두4989-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s22~s24 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬RealtyTarget, JustifiedExcuse, ¬FreeShareExcluded |
| 2000두5968-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s20 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 17개; 전제에서 따라 나옴: RealtyBody, ¬JustifiedExcuse, ¬DemolitionExempt, ¬MandatoryArea |
| 2002두11479-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s15,s16 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2002두11479-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s18~s20 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: RealtyBody, ¬JustifiedExcuse, GraceOver |
| 2002두4068-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 20개; 전제에서 따라 나옴: ¬NoClaim |
| 2003두7651-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s16 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ProvisionalPayment, LendingLike |
| 2004두8170-1 | no_facts·부분 | 유지. 사유·분류가 원문·규칙과 맞음 | s9 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬NoClaim, LendingLike |
| 2005두1558-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s16,s17 | 법원 결론 미정(반대 방향 없음); 양방향 모형 21개 |
| 2005두9415-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2005두9552-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s19~s21 | `¬ShareTarget` 증명 안 됨(`ShareTarget` 모형); 양방향 모형 20개; 전제에서 따라 나옴: CountedShare |
| 2006두1098-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s24~s27 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2006두1647-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s21,s25 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2007두18017-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s25,s26 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 2007두23309-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s30,s33 | 법원 결론 미정(반대 방향 없음); 양방향 모형 19개; 전제에서 따라 나옴: ¬NoClaim, LendingLike |
| 2007두23309-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s29~s33 | `LoanTarget` 증명 안 됨(`¬LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬LoanTarget, ¬ProvisionalPayment, ¬LendingLike |
| 2007두5646-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10~s13 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ProvisionalPayment, LendingLike |
| 2010두19294-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10,s13,s19 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2011두16971-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s30,s34 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬NoClaim, ProvisionalPayment, LendingLike |
| 2011두16971-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s38~s46 | `LoanTarget` 증명 안 됨(`¬LoanTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: ¬LoanTarget, ¬ProvisionalPayment, ¬LendingLike |
| 2012두27091-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s39,s42 | 법원 결론 미정(반대 방향 없음); 양방향 모형 20개; 전제에서 따라 나옴: ¬NoClaim |
| 2013두20127-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s12~s19 | `LoanTarget` 증명 안 됨(`¬LoanTarget` 모형); 양방향 모형 17개; 전제에서 따라 나옴: ¬LoanTarget, ¬NoClaim, ¬ProvisionalPayment, ¬LendingLike |
| 2014두44342-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s26~s36 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 21개 |
| 2016두51672-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s10,s14 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬Restricted, ¬JustifiedExcuse |
| 2017두36045-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s38~s42 | `LoanTarget` 증명 안 됨(`¬LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬LoanTarget, NoClaim |
| 85누933-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s17,s18 | 전제 없음(시험 대상 아님) |
| 91누11643-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s54~s56 | 법원 결론 미정(반대 방향 없음); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 91누11643-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s36~s51 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 91누1950-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8,s9 (원심 사실은 대장 사유에 적힌 것만 봄) | 전제 없음(시험 대상 아님) |
| 91누8302-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s7,s16 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬NoClaim, LendingLike |
| 91누8302-2 | no_facts·부분 | 유지. 사유·분류가 원문·규칙과 맞음 | s7,s16 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬NoClaim, LendingLike |
| 92누3854-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8~s10 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 21개 |
| 94누2619-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s8~s11 | 전제 없음(시험 대상 아님) |
| 96누19215-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10~s16 | 전제 없음(시험 대상 아님) |
| 96누19215-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s30~s40 | 전제 없음(시험 대상 아님) |
| 96누3821-1 | no_facts·부분 | 유지. 사유·분류가 원문·규칙과 맞음 | s82 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: RealtyBody, GraceOver |
| 96누3906-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s25 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 21개 |
| 96누3906-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s26 | 전제 없음(시험 대상 아님) |
| 96누3906-4 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10,s29 | 전제 없음(시험 대상 아님) |
| 96누4886-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬RealtyTarget, MandatoryArea |
| 97누10154-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s12~s15 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 97누11812-2 | rule_gap | [전문 미독] 유지. 표시: fromSpecificLender 대응이 곧 다툼의 답이라는 사유. 수신자금 정의를 담으면 어휘 문제로도 볼 수 있음 | s12~s14 | `¬CountedBorrowing` 증명 안 됨(`CountedBorrowing` 모형); 양방향 모형 20개; 전제에서 따라 나옴: CountedBorrowing |
| 97누12068-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s9~s13 | 전제 없음(시험 대상 아님) |
| 97누14163-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s12 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: RealtyBody, GraceOver, ¬FreeShareExcluded |
| 97누14194-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s10~s13 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 21개 |
| 97누18462-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s8~s10 | `¬LoanTarget` 증명 안 됨(`LoanTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬NoClaim, LendingLike |
| 97누2641-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s11,s21 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 97누3736-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s11,s12 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 21개 |
| 97누4036-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8~s10 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 97누4036-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s13,s14 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 98두13102-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s15 | 전제 없음(시험 대상 아님) |
| 98두1482-1 | no_facts | 유지. 분류는 맞음. 대장 사유의 "판결문 전체에 없다"는 지나쳐 고침 | s9,s12,s13 | 전제 없음(시험 대상 아님) |
| 98두2539-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10~s14 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 98두2539-2 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s14 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 98두6029-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s12~s15 | `RealtyTarget` 증명 안 됨(`¬RealtyTarget` 모형); 양방향 모형 21개 |
| 98두7916-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s10~s17 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 18개; 전제에서 따라 나옴: RealtyBody, ¬JustifiedExcuse, ¬DemolitionExempt |
| 99두11738-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s14,s15 | 전제 없음(시험 대상 아님) |
| 99두3379-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9,s10,s12 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 99두4006-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s9~s20 | `¬RealtyTarget` 증명 안 됨(`RealtyTarget` 모형); 양방향 모형 19개; 전제에서 따라 나옴: ¬JustifiedExcuse, ¬DemolitionExempt |
| 99두4310-1 | no_facts | 유지. 분류는 맞음. 대장 사유의 "판결문 전체에 없다"는 지나쳐 고침 | s14,s22,s27 | 전제 없음(시험 대상 아님) |
| 99두4310-3 | no_facts | 유지. 분류는 맞음. 대장 사유의 "판결문 전체에 없다"는 지나쳐 고침 | s14,s27,s31,s32 | 전제 없음(시험 대상 아님) |
| 99두8107-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s11,s14,s15 | 전제 없음(시험 대상 아님) |

## gift48

| 쟁점 | 분류 | 판정 | 근거 문장 | 반대 결론 시험 |
|---|---|---|---|---|
| 2011두21447-1 | court_undetermined | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s139,s143,s145,s147 (환송 부분만 골라 읽음) | 전제 없음(시험 대상 아님) |
| 2012두22706-1 | rule_gap·부분 | [전문 미독] 유지. 표시: ¬TrustRoute는 s12 "인수하였다고 볼 만한 자료가 없"이라는 판단을 받아야 서서 증명으로 치지 않음. s15의 '위임은 공익신탁이 아니다'는 이 판결의 법리 | s12,s15,s16 | `TimelyRoute` 증명 안 됨(`¬TimelyRoute` 모형); 양방향 모형 10개; 전제에서 따라 나옴: ¬OldLaw, ¬OldDecedentRoute, ¬TimelyRoute |
| 2016두58659-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s9,s10,s21 | `OverFivePercent` 증명 안 됨(`¬OverFivePercent` 모형); 양방향 모형 13개 |
| 2019두56418-1 | no_facts·부분 | 유지. 사유·분류가 원문·규칙과 맞음 | s14,s15,s25, 1심 처분 경위 | `¬OverFivePercent` 증명 안 됨(`OverFivePercent` 모형); 양방향 모형 13개 |
| 2019두56418-2 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s15,s25 | 법원 결론 미정(반대 방향 없음); 양방향 모형 13개 |
| 2025두30806-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s25 | `¬OldDecedentRoute` 증명 안 됨(`OldDecedentRoute` 모형); 양방향 모형 12개; 전제에서 따라 나옴: ListedBusiness |
| 83누578-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s14,s31 | 전제 없음(시험 대상 아님) |
| 85누355-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s23 | 법원 결론 미정(반대 방향 없음); 양방향 모형 12개; 전제에서 따라 나옴: ListedBusiness |
| 91누4355-1 | no_facts | 유지. 표시: 인정 절차가 있었는지 문장만으로는 애매 | s10 | `¬RevokedBreach` 증명 안 됨(`RevokedBreach` 모형); 양방향 모형 13개 |
| 91누9046-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s8~s10 | `OldDecedentRoute` 증명 안 됨(`¬OldDecedentRoute` 모형); 양방향 모형 12개; 전제에서 따라 나옴: ListedBusiness |
| 92누17716-1 | rule_gap | [전문 미독] 유지. 사유·분류가 원문·규칙과 맞음 | s9~s12 | 전제 없음(시험 대상 아님) |
| 96누10461-1 | rule_gap·부분 | [전문 미독] 유지. 표시: 다툰 것(법령 효력·지분 구분)이 규칙에 없어 부분 증명에 둔 앞선 판정을 유지 | s13~s17 | `OldHeirRoute` 증명 안 됨(`¬OldHeirRoute` 모형); 양방향 모형 11개; 전제에서 따라 나옴: ListedBusiness, ¬OldHeirRoute |
| 96누2644-1 | no_facts | 유지. 사유·분류가 원문·규칙과 맞음 | s8,s9 | 전제 없음(시험 대상 아님) |
| 96누3494-1 | rule_gap·부분 | [전문 미독] 유지. 표시: 다툰 것(세무서장 보고·소급 연장)이 규칙에 없음 | s8,s9 | `¬LongTermExempt` 증명 안 됨(`LongTermExempt` 모형); 양방향 모형 12개; 전제에서 따라 나옴: LongTermExempt |
| 96누7700-1 | rule_gap | [전문 미독] 유지. 표시: 원고의 사업에 관한 사실 문장도 없어 no_facts로도 볼 수 있음. 분류는 두었음 | s8,s9 | 전제 없음(시험 대상 아님) |
| 97누13320-1 | court_undetermined | 유지. 사유·분류가 원문·규칙과 맞음 | s12,s13 | 법원 결론 미정(반대 방향 없음); 양방향 모형 12개; 전제에서 따라 나옴: ListedBusiness |
