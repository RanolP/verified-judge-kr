import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
문장 대장: `docs/vat17/ledger/2007두18017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du18017

namespace I1

/-!
## 쟁점 2007두18017-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s32] 원문: "안분계산하여야 한다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼은 공통매입세액을 공급가액 비율로 안분해야 하는지(시행령 제61조 제1항)이다. 안분 산식과 적용 요건은 규칙에 없다. 면세사업에도 쓰였다는 것만으로 증명하면 다툼과 무관하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "가스·전기료와 건물의 관리비로서 실지 귀속을 구분할 수 없는 이 사건 공통매입세액은 과세사업과 면세사업의 공급가액이 있는 경우" -/
  f1 : Use.exempt ∈ w.usedFor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ExemptUse w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedFor := [Use.exempt] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du18017
