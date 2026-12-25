import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2009-05-14 선고 2006두17390 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2006두17390.md` (sha256 `0b5339dccab4da8c…`).
문장 대장: `docs/adm19/ledger/2006두17390.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2006Du17390

namespace I1

/-!
## 쟁점 2006두17390-1 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s11] 원문: "당초 신고 세액에 대한 위법사유도 함께 주장할 수 있다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: absorb, absorb_after_22_2, contest_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부과처분의 취소를 구하는 소송" -/
  f1 : w.act = some (.determination .second)
  /-- [s11] 원문: "그 세액을 증액한 피고의 이 사건 부과처분" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ CanContestFirst w := by
  exact ⟨.increase hf.f1 (.stated hf.f2), hf.f1, .stated hf.f2⟩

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

end VJK.Admin.TaxAction.Ledger.Cases.C2006Du17390
