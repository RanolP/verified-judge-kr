import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2005-06-10 선고 2003두12721 (종합소득세및주민세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-06-10_2003두12721.md` (sha256 `4eb3b89a381e828f…`).
문장 대장: `docs/adm19/ledger/2003두12721.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2003Du12721

namespace I1

/-!
## 쟁점 2003두12721-1 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s9] 원문: "납세의무자는 증액경정처분만을 쟁송의 대상으로 삼아 당초 신고하거나 결정된 과세표준과 세액에 대하여도 함께 취소를 청구할 수 있음은"

이 판결이 스스로 세운 법리로 증명함: absorb, contest_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 종합소득세 및 주민세 부과처분" -/
  f1 : w.act = some (.determination .second)
  /-- [s10] 원문: "소득을 과소 신고한 것을 발견하고 그 가공 매입금액을 필요경비에서 부인하여 그에 해당하는 종합소득세 및 소득세할 주민세를 경정" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ Barred { w with act := some (.determination .first) } ∧ CanContestFirst w := by
  exact ⟨.increase hf.f1 (.stated hf.f2), .absorbed rfl (.stated hf.f2), hf.f1, .stated hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2003Du12721
