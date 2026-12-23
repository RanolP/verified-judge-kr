import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1989-12-12 선고 89누1490 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_89누1490.md` (sha256 `96c9b9527c3e0dc6…`).
문장 대장: `docs/inh13/ledger/89누1490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C89Nu1490

namespace I1

/-!
## 쟁점 89누1490-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "원심으로서는 먼저 원고들의 소외 이왕강과 같은 이기성에 대한 채무의 존재여부를 심리판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 대출금으로 변제하였다는 채무의 존재 여부를 심리하지 않은 채 용도가 명백하다고 본 원심을 법리오해·심리미진으로 파기환송하였을 뿐, 27,636,270원의 용도가 객관적으로 명백한지(산입이 적법한지)는 결론내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 망인은 50,000,000원을 대출받아" -/
  f1 : w.source = .borrowing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .borrowing }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누1490-2 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s20] 원문: "소외 망 이대형의 소외 김영에 대한 15,000,000원 채무중 상속개시 당시 8,000,000원이 남아 있었던 사실이 적법하게 인정되고 그 증거취사과정에 소론과 같은 위법이 없으므로 위 논지는 이유없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소외 망 이대형의 소외 김영에 대한 15,000,000원 채무" -/
  f1 : w.item = .debt
  /-- [s20] 원문: "소외 김영에 대한 15,000,000원 채무중 상속개시 당시 8,000,000원이 남아 있었던 사실이 적법하게 인정되고" -/
  f2 : w.owed = true

theorem holding (w : World) (hf : Findings w) : ResidentDeduction w := by
  simp only [ResidentDeduction, hf.f1]
  exact hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C89Nu1490
