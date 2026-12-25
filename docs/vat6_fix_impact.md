# vat6 고침 A·B·C의 영향: 컴파일로 센 결과

대상: `docs/independent_review_vat6_fixes.md`의 틀림 A·B·C. 병합 커밋 `61ea0b22` 상태(증명 29, 부분 25, 미증명 65)의 임시 복사본에서 세었다. 저장소의 vat6 규칙·대장·사건 파일은 바꾸지 않았다.

**A는 규칙에 반영됐다.** `c2d61317`을 병합한 `Rules.lean`의 `BusinessTransfer`에 두 항을 붙였다(병합으로 생긴 2014년 항 뒤). B와 C는 반영하지 않았다(5절의 결정이 먼저다).

- vat6 모듈(`Rules`와 사건 102개) 빌드: 반영 전후 모두 성공. 대장의 수는 전후 모두 증명 29, 부분 25, 미증명 65다.
- 2002두8800-1, 85누517-1의 `holding`은 그대로 선다.
- 5-A의 반례 `k8800_all`, `k517_all`(병합으로 생긴 2014년 항만 채운 것)은 반영 전에는 컴파일되고 반영 뒤에는 실패한다. 두 모델에서 `¬ Excluded`가 증명되고, 모든 `w`에서 `NotBusinessTransfer w → ¬ BusinessTransfer w`가 증명된다.
- 아래 1~4절의 수는 병합 전 상태(`61ea0b22`)에서 센 것이다. 6절의 diff도 그때의 `Rules.lean`에 대한 것이다. 지금 규칙에 C와 합친 diff는 적용되지 않는다. B는 `git apply --check`를 통과하지만 다시 빌드하지 않았다.

## 0. 결과

| 고침 | 내려가는 증명 | 내려가는 부분 증명 | 판결문 전제로 되살릴 수 있는 것 |
|---|---|---|---|
| A | 0 | 0 | 해당 없음 |
| B (단독) | 14 | 0 | 4 |
| C (제14조 제4호) | 3 | 5 | 증명 2, 부분 3 |
| A+B+C | 12 | 5 | 증명 2, 부분 3 |

- A+B+C를 함께 적용하면 증명 29 → 17, 부분 25 → 20이다. 되살리면 증명 19, 부분 23이다.
- 앞 검토의 예상(C: 증명 2, 부분 4)과 다르다. 90누6873-1(경매, 거래일 상한만 있음)과 84누330-1(선박 경매)이 더 내려간다.
- 되살림은 "빠진 연언지가 새 전제에서 증명된다"를 컴파일한 것이다. 사건 파일·대장에는 넣지 않았다.

## 1. 세는 방법

세 고침은 `Supplied`나 `Transferred`에 조건 X를 더할 뿐이다. 그래서 증명이 내려가는지는 그 사건의 `Findings`·`Assessments`에서 X가 따라 나오는지로 정해진다.

1. 규칙을 고쳐 `VerifiedJudgeKr.VAT`의 vat6 모듈을 빌드했다(`LEAN_NUM_THREADS=4`). 고치기 전과 A는 전부 성공했다. 실패 모듈 수는 B 15, C 11, A+B+C 20이다.
2. 모듈 실패에는 증명 본문만 고치면 되는 것이 섞여 있다. 그래서 쟁점마다 `∃ w, Findings w (∧ Assessments w) ∧ ¬ X w`(반례)를 컴파일했다. 반례가 선 쟁점이 "내려감"이다.
3. 반례가 없는 (쟁점, 고침) 42쌍은 `∀ w, Findings w → … → X w`를 컴파일했다. 42쌍 모두 성공했다(rc=0).

증명 본문만 고치면 되는 모듈: B의 2004두10593(−1 쟁점은 내려가지 않는다), C의 85누517, 94누15424, 2004두10593.

## 2. A: `BusinessTransfer`에 셋째·넷째 갈래 배제를 더함

내려가는 증명·부분 증명은 없다. `BusinessTransfer`나 `Excluded`를 goal로 둔 증명이 없기 때문이다. `BusinessTransfer`와 `NotBusinessTransfer`가 함께 서던 두 쟁점의 전제는 다음과 같다.

### 2002두8800-1

- 셋째 갈래(양수인이 다른 사업): s9의 `transfereeSameBusiness = some false`, `date = 19990727`이 이미 전제다. A를 적용해도 증명이 그대로 선다.
- 넷째 갈래(횟수 기준 매매업자의 건물): 취득·판매 횟수를 말하는 문장이 없다.
- `excluded`: 승계에서 뺀 항목의 목록을 말하는 문장이 없다.
- 사업양도 부정: s9(제1심 판단 "사업의 동일성을 유지 … 볼 수 없어 사업양도에 해당하지 않는다"), s10(대법원이 수긍).

### 85누517-1

- 셋째 갈래: s8의 `transfereeSameBusiness = some false`, `date = 19810415`가 이미 전제다. 증명이 그대로 선다.
- 넷째 갈래: 횟수를 말하는 문장이 없다.
- `excluded`: s8은 "이 사건 부동산만을 매수하였을 뿐 … 부동산임대업을 양수하여 그 권리의무를 승계하지 아니한 사실"이라고 한다. 승계에서 뺀 항목을 낱낱이 적은 목록은 아니다.
- 사업양도 부정: s8(승계 부정 사실), s12(포괄승계를 전제로 한 상고이유 배척).

## 3. B: `Supplied`에 `¬ BusinessTransfer`를 더함

내려가는 증명 14건: 2002두8800-1, 2005두10453-1, 2006두14773-1, 2006두2459-1, 2014두1956-2, 85누416-1, 85누517-1, 89누4574-1, 90누6873-1, 91누6221-1, 92누8323-1, 94누15424-1, 95누12132-1, 95누8225-1. 부분 증명은 없다.

A를 먼저 적용하면 2002두8800-1과 85누517-1은 셋째 갈래로 `¬ BusinessTransfer`가 따라 나와 내려가지 않는다(12건).

### 되살릴 수 있는 것(B 단독 4건)

| 쟁점 | 더할 전제 | 근거 | 성격 |
|---|---|---|---|
| 2006두2459-1 | `w.date = 20001030`, `w.transfereeSimplified = some true` | s9 "2000. 10. 30. … 매도", "소외인은 … 간이과세자로 사업자등록" | 사실. 법원이 이 이유로 판단한 것은 아니다 |
| 89누4574-1 | `¬ BusinessTransfer w` | s9 "사업의 양도에 해당한다고 할 수는 없다"(원심 판단을 옳다고 함) | 평가. 결론을 전제로 받는다 |
| 2002두8800-1 | `¬ BusinessTransfer w` | s9, s10 | 평가. A를 적용하면 필요 없다 |
| 85누517-1 | `¬ BusinessTransfer w` | s8, s12 | 평가(승계 부정 문장). A를 적용하면 필요 없다 |

### 되살릴 수 없는 것(10건)

사업양도를 판단한 문장을 찾지 못했다: 2005두10453-1(s8은 시설을 조합에 판 사실), 2006두14773-1, 85누416-1(빌린 원부자재의 반환), 90누6873-1(경매), 91누6221-1, 92누8323-1, 94누15424-1(경매), 95누12132-1(s10: 양도 전에 임대차를 끝내고 명도), 95누8225-1, 2014두1956-2(차량 개별 판매).

이 가운데는 사업양도와 무관해 보이는 거래가 있다. 그러나 `BusinessTransfer`를 부정하려면 `excluded`(뺀 항목 전부)나 `identityKept`를 거쳐야 해서, "무관함"은 지금 규칙의 전제가 되지 못한다.

## 4. C: 1981-01-01 전 거래에는 대가를 요구

### 조문

- 영 제14조 제4호, 대통령령 제10034호(1980-09-27): "공매ㆍ경매ㆍ수용ㆍ현물출자ㆍ기타 계약상 또는 법률상의 원인에 의하여 **대가를 받고** 재화를 인도 또는 양도하는 것" (legalize-kr `c27c316c09a`).
- 대통령령 제10121호(1980-12-31, 시행 1981-01-01)가 "대가를 받고"를 삭제했다. 부칙 제2조는 "이 영 시행후 최초로 공급하거나 공급받는 분부터" 적용한다(`9f4efd55787`).
- 이 문구는 제4호에만 있고 제1~3호(매매, 가공, 교환)에는 없다. 그래서 아래 C는 `auction`, `expropriation`, `transfer`, `inKind`, `loanReturn`에만 요구한다.

### 내려가는 것

- 증명 3건: 2006두14773-1, 85누416-1, 90누6873-1
- 부분 증명 5건: 2010두29192-2, 2018두33005-3, 84누330-1, 93누12503-1, 98두16644-3

### 거래일과 대가

| 쟁점 | 판결문의 거래일 | 판결문의 대가 | 되살림 전제 |
|---|---|---|---|
| 85누416-1 | s8: 1982.1.2~5.18과 1983.3.31에 빌림. 갚은 날은 없음 | 동종·동량 반환. "대가" 문구 없음 | `19820102 ≤ w.date`(갚은 날은 빌린 날 뒤) |
| 90누6873-1 | 없음(상한 1991-07-12만) | s8: 경매대금이 근저당권자에게 배당되고 원고는 배당받지 못함 | `w.paid = some true`. 채권자 배당을 "대가를 받고"로 볼지는 사람이 정할 일 |
| 98두16644-3 | 찾지 못함 | s13: "양도대가 전액" | `w.paid = some true` |
| 93누12503-1 | s9: 1987.5.~7. 건축, "같은 해 11. 31." 기부채납(원문 날짜 오기) | s10: 점용권 취득과 대가관계 | `19870501 ≤ w.date` |
| 2010두29192-2 | s13: 2001. 3. 15. 양도 | 이 쟁점에는 필요 없음 | `w.date = 20010315` |
| 2006두14773-1 | 대법원 판결문에 없음 | 없음 | 없음(하급심 2005누20469는 읽지 않음) |
| 2018두33005-3 | 없음(s36) | 없음 | 없음 |
| 84누330-1 | 없음(상한 1985-09-24만) | 경락대금을 말하는 문장 없음 | 없음 |

A+B+C를 함께 적용하면 85누416-1과 90누6873-1은 B에서도 내려가고 B 전제가 없으므로 되살아나지 않는다. 남는 되살림은 증명 2건(2006두2459-1, 89누4574-1), 부분 3건(98두16644-3, 93누12503-1, 2010두29192-2)이다.

### 참고: 모든 원인에 대가를 요구하는 경우

앞 검토의 문장을 글자 그대로 읽어 매매·교환·가공에도 요구하면 증명 10건, 부분 24건이 내려간다. 조문 근거가 없어 권하지 않으며, 되살림은 **못 셈**.

- 증명: 2005두10453-1, 2006두14773-1, 2006두2459-1, 2014두1956-2, 85누416-1, 89누4574-1, 90누6873-1, 91누6221-1, 92누8323-1, 95누8225-1
- 부분: 2000두7520-3, 2004두8422-1, 2005두17294-1, 2005두2926-1, 2008두13446-1, 2008두9737-1, 2009두22256-1, 2010두29192-2, 2011두30281-1, 2017두65524-1, 2018두33005-3, 80누565-1, 82누86-1, 84누279-1, 84누330-1, 85누763-1, 89누4574-2, 89누7283-1, 93누12503-1, 93누524-1, 96누12627-1, 96누19550-1, 96누3371-2, 98두16644-3

## 5. 사람이 정할 것

1. B의 평가 전제(`¬ BusinessTransfer`)를 받을지. 결론의 일부를 전제로 받는 것이다.
2. 사업양도와 무관한 거래(개별 동산 판매, 원자재 반환 등)를 `¬ BusinessTransfer`로 말할 갈래를 규칙에 둘지. 없으면 B로 10건이 남아 내려간다.
3. 90누6873-1의 채권자 배당을 "대가를 받고"로 볼지.

## 6. 적용할 규칙 차이

A·B·C의 diff는 각각 고치기 전 `Rules.lean`에 하나만 적용하는 것이다. B와 C가 같은 예시 줄을 고쳐 차례로는 적용되지 않으므로, 셋을 함께 적용할 때는 마지막의 합친 diff를 쓴다. 규칙만 고치므로 위의 "내려가는" 쟁점은 사건 파일·대장을 따로 고쳐야 빌드가 선다.

### A

```diff
--- a/VerifiedJudgeKr/VAT/Supply/Rules.lean
+++ b/VerifiedJudgeKr/VAT/Supply/Rules.lean
@@ -209,7 +209,9 @@
 def BusinessTransfer (w : World) : Prop :=
   ((∃ l, w.excluded = some l ∧ ∀ i ∈ l, Omissible w.date i) ∨ w.identityKept) ∧
   (20000101 ≤ w.date ∧ w.date < 20060209 → w.transfereeSimplified = some false) ∧
-  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false)
+  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false) ∧
+  ¬ (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∧
+  ¬ (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))
 
 /-- 사업양도가 아니라고 사실에서 말할 수 있는 경우. -/
 def NotBusinessTransfer (w : World) : Prop :=
```

### B

`Supplied`를 `NotBusinessTransfer` 뒤로 옮기고 그에 따라 정리·예시를 고친다.

```diff
--- a/VerifiedJudgeKr/VAT/Supply/Rules.lean
+++ b/VerifiedJudgeKr/VAT/Supply/Rules.lean
@@ -181,9 +181,6 @@
 def Transferred (w : World) : Prop :=
   w.actor = some .supplier ∧ ∃ c, w.cause = some c ∧ TransferredBy w c
 
-/-- 사업자의 재화 공급(법 제6조① 본문 요건). 제6조⑥의 제외는 `Excluded`로 따로 둔다. -/
-def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w
-
 /-- 공급 시점까지 폐업하지 않았다(폐업일이 거래일보다 뒤이거나 같다). -/
 def OpenAtSupply (w : World) : Prop := ∃ d, w.closedOn = some d ∧ w.date ≤ d
 
@@ -223,6 +220,10 @@
   -- (95누92, 2010두29192). 부동산매매업은 횟수 기준(시행규칙 제1조①)으로만 끌어낸다.
   (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))
 
+/-- 사업자의 재화 공급(법 제6조① 본문 요건). 사업의 양도는 공급이 아니다(법 제6조⑥ 제2호).
+담보 제공·물납 제외는 `TransferCause`가 맡는다. -/
+def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w ∧ ¬ BusinessTransfer w
+
 /-- 공급으로 보지 않는 것(법 제6조⑥ 각호). -/
 def Excluded (w : World) : Prop :=
   BusinessTransfer w ∨ w.cause = some .securityProvision ∨
@@ -277,7 +278,7 @@
 
 theorem not_supplied_of_cause {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferCause c) :
     ¬ Supplied w := by
-  intro ⟨_, _, _, c', h', hc'⟩
+  intro ⟨_, _, ⟨_, c', h', hc'⟩, _⟩
   rw [h] at h'
   cases h'
   apply hc
@@ -286,7 +287,7 @@
 /-- 수탁자 처분(`a = .trustee`)은 법 제10조⑧ 시행(2018. 1. 1.) 전이어야 한다. -/
 theorem not_supplied_of_actor {w : World} {a : Actor} (h : w.actor = some a) (ha : a ≠ .supplier)
     (_hd : a = .trustee → w.date < 20180101) : ¬ Supplied w := by
-  intro ⟨_, _, h', _⟩
+  intro ⟨_, _, ⟨h', _⟩, _⟩
   rw [h] at h'
   exact ha (Option.some.inj h')
 
@@ -301,28 +302,32 @@
 
 private theorem sold_of (w : World) (ho : w.object = some .building) (hb : w.business = some .rental)
     (hu : w.usedInBusiness = some true) (ha : w.actor = some .supplier) {c : Cause} (hc : w.cause = some c)
-    (h : TransferredBy w c) : Supplied w :=
-  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, c, hc, h⟩
+    (h : TransferredBy w c) (ht : ¬ BusinessTransfer w) : Supplied w :=
+  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ⟨ha, c, hc, h⟩, ht⟩
 
 example : Supplied (auctionSale 20060208 .forced) :=
   sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20060208 : Nat) < 20060209 by decide))
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (auctionSale 20060209 .forced) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (auctionSale 20080221 .otherCivil) :=
   sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩)
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (auctionSale 20080222 .otherCivil) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (expropriated 20070227) :=
   sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20070227 : Nat) < 20070228 by decide))
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (expropriated 20070228) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, ExpropriationSupplies, expropriated, auctionSale, World.base] at h
 example : Supplied { expropriated 20130214 with demolitionCompensation := some false } :=
   sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩)
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied { expropriated 20130215 with demolitionCompensation := some false } := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   rcases h with h | ⟨h, _⟩
   · exact absurd h (show ¬ (20130215 : Nat) < 20070228 by decide)
   · exact absurd h (show ¬ (20130215 : Nat) < 20130215 by decide)
```

### C

```diff
--- a/VerifiedJudgeKr/VAT/Supply/Rules.lean
+++ b/VerifiedJudgeKr/VAT/Supply/Rules.lean
@@ -169,10 +169,16 @@
 def ExpropriationSupplies (w : World) : Prop :=
   w.date < 20070228 ∨ (w.date < 20130215 ∧ w.demolitionCompensation = some false)
 
+/-- 시행령 제14조 제4호의 "대가를 받고"(1981. 1. 1. 시행 대통령령 제10121호가 삭제, 부칙 제2조). -/
+def PaidBefore1981 (w : World) : Prop := w.date < 19810101 → w.paid = some true
+
 /-- 원인 `c`에 의한 인도·양도가 그 거래 시점에 공급의 원인이 된다. -/
 def TransferredBy (w : World) : Cause → Prop
-  | .auction => AuctionSupplies w
-  | .expropriation => ExpropriationSupplies w
+  | .auction => AuctionSupplies w ∧ PaidBefore1981 w
+  | .expropriation => ExpropriationSupplies w ∧ PaidBefore1981 w
+  | .transfer => PaidBefore1981 w
+  | .inKind => PaidBefore1981 w
+  | .loanReturn => PaidBefore1981 w
   | c => TransferCause c
 
 /-- 지목된 공급자가 인도·양도했다. 수탁자가 처분한 신탁재산은 위탁자·수익자의 양도가 아니다
@@ -281,7 +287,7 @@
   rw [h] at h'
   cases h'
   apply hc
-  cases c <;> first | exact hc' | trivial
+  cases c <;> first | exact hc' | exact hc'.1 | trivial
 
 /-- 수탁자 처분(`a = .trustee`)은 법 제10조⑧ 시행(2018. 1. 1.) 전이어야 한다. -/
 theorem not_supplied_of_actor {w : World} {a : Actor} (h : w.actor = some a) (ha : a ≠ .supplier)
@@ -305,25 +311,25 @@
   ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, c, hc, h⟩
 
 example : Supplied (auctionSale 20060208 .forced) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20060208 : Nat) < 20060209 by decide))
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inl (show (20060208 : Nat) < 20060209 by decide), fun h => absurd h (show ¬ (20060208 : Nat) < 19810101 by decide)⟩
 example : ¬ Supplied (auctionSale 20060209 .forced) := by
   intro ⟨_, _, _, c, hc, h⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (auctionSale 20080221 .otherCivil) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩)
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩, fun h => absurd h (show ¬ (20080221 : Nat) < 19810101 by decide)⟩
 example : ¬ Supplied (auctionSale 20080222 .otherCivil) := by
   intro ⟨_, _, _, c, hc, h⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (expropriated 20070227) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20070227 : Nat) < 20070228 by decide))
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inl (show (20070227 : Nat) < 20070228 by decide), fun h => absurd h (show ¬ (20070227 : Nat) < 19810101 by decide)⟩
 example : ¬ Supplied (expropriated 20070228) := by
   intro ⟨_, _, _, c, hc, h⟩; cases hc
   simp [TransferredBy, ExpropriationSupplies, expropriated, auctionSale, World.base] at h
 example : Supplied { expropriated 20130214 with demolitionCompensation := some false } :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩)
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩, fun h => absurd h (show ¬ (20130214 : Nat) < 19810101 by decide)⟩
 example : ¬ Supplied { expropriated 20130215 with demolitionCompensation := some false } := by
   intro ⟨_, _, _, c, hc, h⟩; cases hc
-  rcases h with h | ⟨h, _⟩
+  rcases h.1 with h | ⟨h, _⟩
   · exact absurd h (show ¬ (20130215 : Nat) < 20070228 by decide)
   · exact absurd h (show ¬ (20130215 : Nat) < 20130215 by decide)
 
```

### A+B+C 합친 것

```diff
--- a/VerifiedJudgeKr/VAT/Supply/Rules.lean
+++ b/VerifiedJudgeKr/VAT/Supply/Rules.lean
@@ -169,10 +169,16 @@
 def ExpropriationSupplies (w : World) : Prop :=
   w.date < 20070228 ∨ (w.date < 20130215 ∧ w.demolitionCompensation = some false)
 
+/-- 시행령 제14조 제4호의 "대가를 받고"(1981. 1. 1. 시행 대통령령 제10121호가 삭제, 부칙 제2조). -/
+def PaidBefore1981 (w : World) : Prop := w.date < 19810101 → w.paid = some true
+
 /-- 원인 `c`에 의한 인도·양도가 그 거래 시점에 공급의 원인이 된다. -/
 def TransferredBy (w : World) : Cause → Prop
-  | .auction => AuctionSupplies w
-  | .expropriation => ExpropriationSupplies w
+  | .auction => AuctionSupplies w ∧ PaidBefore1981 w
+  | .expropriation => ExpropriationSupplies w ∧ PaidBefore1981 w
+  | .transfer => PaidBefore1981 w
+  | .inKind => PaidBefore1981 w
+  | .loanReturn => PaidBefore1981 w
   | c => TransferCause c
 
 /-- 지목된 공급자가 인도·양도했다. 수탁자가 처분한 신탁재산은 위탁자·수익자의 양도가 아니다
@@ -181,9 +187,6 @@
 def Transferred (w : World) : Prop :=
   w.actor = some .supplier ∧ ∃ c, w.cause = some c ∧ TransferredBy w c
 
-/-- 사업자의 재화 공급(법 제6조① 본문 요건). 제6조⑥의 제외는 `Excluded`로 따로 둔다. -/
-def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w
-
 /-- 공급 시점까지 폐업하지 않았다(폐업일이 거래일보다 뒤이거나 같다). -/
 def OpenAtSupply (w : World) : Prop := ∃ d, w.closedOn = some d ∧ w.date ≤ d
 
@@ -209,7 +212,9 @@
 def BusinessTransfer (w : World) : Prop :=
   ((∃ l, w.excluded = some l ∧ ∀ i ∈ l, Omissible w.date i) ∨ w.identityKept) ∧
   (20000101 ≤ w.date ∧ w.date < 20060209 → w.transfereeSimplified = some false) ∧
-  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false)
+  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false) ∧
+  ¬ (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∧
+  ¬ (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))
 
 /-- 사업양도가 아니라고 사실에서 말할 수 있는 경우. -/
 def NotBusinessTransfer (w : World) : Prop :=
@@ -223,6 +228,10 @@
   -- (95누92, 2010두29192). 부동산매매업은 횟수 기준(시행규칙 제1조①)으로만 끌어낸다.
   (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))
 
+/-- 사업자의 재화 공급(법 제6조① 본문 요건). 사업의 양도는 공급이 아니다(법 제6조⑥ 제2호).
+담보 제공·물납 제외는 `TransferCause`가 맡는다. -/
+def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w ∧ ¬ BusinessTransfer w
+
 /-- 공급으로 보지 않는 것(법 제6조⑥ 각호). -/
 def Excluded (w : World) : Prop :=
   BusinessTransfer w ∨ w.cause = some .securityProvision ∨
@@ -277,16 +286,16 @@
 
 theorem not_supplied_of_cause {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferCause c) :
     ¬ Supplied w := by
-  intro ⟨_, _, _, c', h', hc'⟩
+  intro ⟨_, _, ⟨_, c', h', hc'⟩, _⟩
   rw [h] at h'
   cases h'
   apply hc
-  cases c <;> first | exact hc' | trivial
+  cases c <;> first | exact hc' | exact hc'.1 | trivial
 
 /-- 수탁자 처분(`a = .trustee`)은 법 제10조⑧ 시행(2018. 1. 1.) 전이어야 한다. -/
 theorem not_supplied_of_actor {w : World} {a : Actor} (h : w.actor = some a) (ha : a ≠ .supplier)
     (_hd : a = .trustee → w.date < 20180101) : ¬ Supplied w := by
-  intro ⟨_, _, h', _⟩
+  intro ⟨_, _, ⟨h', _⟩, _⟩
   rw [h] at h'
   exact ha (Option.some.inj h')
 
@@ -301,29 +310,33 @@
 
 private theorem sold_of (w : World) (ho : w.object = some .building) (hb : w.business = some .rental)
     (hu : w.usedInBusiness = some true) (ha : w.actor = some .supplier) {c : Cause} (hc : w.cause = some c)
-    (h : TransferredBy w c) : Supplied w :=
-  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, c, hc, h⟩
+    (h : TransferredBy w c) (ht : ¬ BusinessTransfer w) : Supplied w :=
+  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ⟨ha, c, hc, h⟩, ht⟩
 
 example : Supplied (auctionSale 20060208 .forced) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20060208 : Nat) < 20060209 by decide))
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inl (show (20060208 : Nat) < 20060209 by decide), fun h => absurd h (show ¬ (20060208 : Nat) < 19810101 by decide)⟩
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (auctionSale 20060209 .forced) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (auctionSale 20080221 .otherCivil) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩)
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩, fun h => absurd h (show ¬ (20080221 : Nat) < 19810101 by decide)⟩
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (auctionSale 20080222 .otherCivil) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
 example : Supplied (expropriated 20070227) :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20070227 : Nat) < 20070228 by decide))
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inl (show (20070227 : Nat) < 20070228 by decide), fun h => absurd h (show ¬ (20070227 : Nat) < 19810101 by decide)⟩
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied (expropriated 20070228) := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
   simp [TransferredBy, ExpropriationSupplies, expropriated, auctionSale, World.base] at h
 example : Supplied { expropriated 20130214 with demolitionCompensation := some false } :=
-  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩)
+  sold_of _ rfl rfl rfl rfl rfl ⟨Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩, fun h => absurd h (show ¬ (20130214 : Nat) < 19810101 by decide)⟩
+    (by simp [BusinessTransfer, auctionSale, expropriated, World.base])
 example : ¬ Supplied { expropriated 20130215 with demolitionCompensation := some false } := by
-  intro ⟨_, _, _, c, hc, h⟩; cases hc
-  rcases h with h | ⟨h, _⟩
+  intro ⟨_, _, ⟨_, c, hc, h⟩, _⟩; cases hc
+  rcases h.1 with h | ⟨h, _⟩
   · exact absurd h (show ¬ (20130215 : Nat) < 20070228 by decide)
   · exact absurd h (show ¬ (20130215 : Nat) < 20130215 by decide)
 
```
