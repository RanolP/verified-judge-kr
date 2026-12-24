import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2002-04-23 선고 2000두5852 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-23_2000두5852.md` (sha256 `552f15016d71870b…`).
문장 대장: `docs/pit88/ledger/2000두5852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2000Du5852

namespace I1

/-!
## 쟁점 2000두5852-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "원심이, 원고가 소외인과 동업계약을 체결하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 소유인 이 사건 대지지분" -/
  f1 : w.asset = some .realEstate
  /-- [s10] 원문: "대지지분을 출자한 것으로 인정" -/
  f2 : w.form = some .partnershipContribution

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .partnershipContribution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2000Du5852
