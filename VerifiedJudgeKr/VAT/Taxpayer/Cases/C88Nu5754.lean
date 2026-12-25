import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1989-02-14 선고 88누5754 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누5754.md` (sha256 `29494f617f907cf7…`).
문장 대장: `docs/vat3/ledger/88누5754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C88Nu5754

namespace I1

/-!
## 쟁점 88누5754-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s14] 원문: "원고의 광업권양도행위에 대하여 한 피고의 이 사건 과세처분이 위법하다고 판단하고 있는 바"

**미증명** (rule_gap): 석회석채광업을 경영하거나 준비한 사실이 없다는 인정(s13)은 있으나, 그로부터 광업권 양도가 사업이 아니라고 끌어내는 일반 규칙이 없고 어휘에도 "그 업을 한 적 없음"이 요건 부정으로 이어지는 길이 없다. 사업자가 아니라는 s14는 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고의 광업권양도행위" -/
  f1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C88Nu5754
