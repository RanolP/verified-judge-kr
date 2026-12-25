import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-02-13 선고 84누549 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-13_84누549.md` (sha256 `8c1c5acb67c0f56b…`).
문장 대장: `docs/pit88/ledger/84누549.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu549

namespace I1

/-!
## 쟁점 84누549-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "자산의 양도에 관한 법리를 오해하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고 소유의 대지" -/
  f1 : w.asset = some .realEstate
  /-- [s7] 원문: "원고 소유의 대지를 위 조합에 출자" -/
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

end VJK.PIT.Transfer.Cases.C84Nu549
