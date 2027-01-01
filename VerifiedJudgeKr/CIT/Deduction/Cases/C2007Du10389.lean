import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/cit19/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2007Du10389

namespace I3

/-!
## 쟁점 2007두10389-3 — 보정용

법원의 결론: 손금에 산입한다
[s16] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (other): 다툼은 판촉물제작비가 판매부대비용인가 접대비인가 하나다. '판매부대비용에 해당한다'를 받으면 결론을 되풀이하고, 친목 목적이 없다는 인정은 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고 발행의 월간지 등의 판매와 관련하여 지급하는 사은품 및 답례품 등의 증정에 따른 지출액" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2007두10389-4 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s16] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (no_facts): 접대비의 요건 가운데 지출 목적(접대로 친목을 두텁게 함)을 말하는 문장이 이 사건에 없다. 지출내용이 식비·숙박비라는 것만으로는 규칙상 목적이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "지출대상이 거래처 등 특정인에게 한정되고" -/
  f1 : w.toBusinessContacts = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.toBusinessContacts = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2007두10389-5 — 보정용

법원의 결론: 손금에 산입한다
[s19] 원문: "위와 같은 원고의 소외 주식회사 등에 대한 어음상의 채권은 대손금에 해당하여 손금에 산입할 수 있다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "어음(이하 ‘이 사건 어음’이라 한다)상의 채권들은 모두 부도발생일부터 6월 이상 경과한" -/
  f1 : w.billDishonoredSixMonths = true
  /-- [s19] 원문: "광고대행사인 소외 주식회사 등으로부터 광고대금 명목으로 1998 사업연도에 어음 액면금 합계" -/
  f2 : w.advanceOutstanding = false

theorem holding (w : World) (hf : Findings w) : w.debtorMortgaged ≠ some true → Deductible w := by
  intro hm
  exact .dishonoredBill (fun h => Bool.false_ne_true (hf.f2.symm.trans h.1)) hf.f1 hm

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    billDishonoredSixMonths := true
    advanceOutstanding := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.CIT.Deduction.Cases.C2007Du10389
