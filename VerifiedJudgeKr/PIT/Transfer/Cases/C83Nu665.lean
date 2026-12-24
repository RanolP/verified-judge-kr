import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-11-26 선고 83누665 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_83누665.md` (sha256 `9c9023c09bb0b4f2…`).
문장 대장: `docs/pit88/ledger/83누665.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu665

namespace I1

/-!
## 쟁점 83누665-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s13] 원문: "상고를 기각"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "소외 보민건설주식회사에게 매도하여" -/
  f2 : w.form = some .sale

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu665
