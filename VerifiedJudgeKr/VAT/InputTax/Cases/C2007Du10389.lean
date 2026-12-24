import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/vat17/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du10389

namespace I1

/-!
## 쟁점 2007두10389-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 매입세액 805,844,816원에 상당하는 재화 또는 용역은 면세사업인 월간지 기사의 제작 및 편집 등을 위하여 사용한 사실" -/
  f1 : w.usedFor = [Use.exempt]

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : ExemptUse w := Or.inl (by simp [hf.f1])
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedFor := [Use.exempt] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du10389
