import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-07-06 선고 2000두1508 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-06_2000두1508.md` (sha256 `fa0c1e7b392f24ef…`).
문장 대장: `docs/pit88/ledger/2000두1508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2000Du1508

namespace I1

/-!
## 쟁점 2000두1508-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s7] 원문: "원고에게 양도소득이 있다고 판단한 것은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s7] 원문: "부동산의 임의경매절차" -/
  f2 : w.form = some .auction
  /-- [s7] 원문: "그 소유권을 상실한 원고" -/
  f3 : w.taxpayerOwned = true

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    taxpayerOwned := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2000Du1508
