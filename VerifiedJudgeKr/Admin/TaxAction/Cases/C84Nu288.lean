import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1984-09-25 선고 84누288 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-25_84누288.md` (sha256 `84d42699cb32f2d6…`).
문장 대장: `docs/adm19/ledger/84누288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C84Nu288

namespace I3

/-!
## 쟁점 84누288-3 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s16] 원문: "원심으로서는 증액갱정처분의 적법여부만 판단하면 될 것"

이 판결이 스스로 세운 법리로 증명함: absorb
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 증액갱정처분에 대한 심판을 거쳐 이 사건 취소소송을 제기한 것" -/
  f1 : w.act = some (.determination .second)
  /-- [s15] 원문: "증액갱정 결정" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ Barred { w with act := some (.determination .first) } := by
  exact ⟨.increase hf.f1 (.stated hf.f2), .absorbed rfl (.stated hf.f2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.TaxAction.Ledger.Cases.C84Nu288
